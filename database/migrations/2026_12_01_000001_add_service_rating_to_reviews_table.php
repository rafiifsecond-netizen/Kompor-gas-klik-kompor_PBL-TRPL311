<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('reviews', function (Blueprint $table) {
            if (! Schema::hasColumn('reviews', 'service_rating')) {
                $table->unsignedTinyInteger('service_rating')->nullable()->after('rating');
            }
            if (! Schema::hasColumn('reviews', 'service_comment')) {
                $table->text('service_comment')->nullable()->after('comment');
            }
        });
    }

    public function down(): void
    {
        Schema::table('reviews', function (Blueprint $table) {
            $cols = [];
            if (Schema::hasColumn('reviews', 'service_rating')) {
                $cols[] = 'service_rating';
            }
            if (Schema::hasColumn('reviews', 'service_comment')) {
                $cols[] = 'service_comment';
            }
            if (! empty($cols)) {
                $table->dropColumn($cols);
            }
        });
    }
};

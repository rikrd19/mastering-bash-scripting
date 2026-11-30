#!/usr/bin/env bash

function_a() {
    local REGION="eu-west-1"
    function_b
}

function_b() {
    function_c
}

function_c() {
    printf 'Region: %s\n' "$REGION"
}

function_a
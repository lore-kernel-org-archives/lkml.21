Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.201
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796300956;
	b=ECVUwkduU1tvPGyP6ujVoAASMbMcv7se5aNG9mED4+/mEORThOnilfP9VeLS6oqUOlbX
	 aXOWEK/jPLchIIyP8z/t3j3nENBqe9JPL7AQKWmHUZLVkjSr7aLJkgfotcBkk5eDzVPca
	 ghucTP2r2lqWkGWk5Gre4/YtEohsmdE1vvAVycDB2hqY9N1WBcrffCPgbQkZfngKxFwJj
	 kZJ74cK938xM0f3HmGS/HJ5H7NQNpLyDX7rvKO4RmUEIwU7jjEpHyAek6yPbk7HxQNEUT
	 qivq9fledE+PwdGlxdhSaq3JGUOL5dlSNMWHHjQjyfeWKj9Cmt4T2uFzr47j8nN0QJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=OSek+lsgfesYuK/thRGQ4nh4JnMa3171j+p0zprHC6g=;
	b=ibxBBMu7J5T0iSQZma40jHmWqf+1r1kqwFTJJzNXB3tPXp8P5xiQ2DtXRhRDdnAs1Khn
	 porHSmas5RsI1j49ayTubUBe9CTq1RX1Zr1Nov1dIjXmQ+ABzdVDp7SsZtXLBldIrndhI
	 2o0RX1PT4SELLO2IbJQVQh8ICJ3S9QkkulHUw8qsuYN47ZlqHMt5G2OLdGd3BfGapFaL6
	 9HYOnZA3Xx44HR/h82ZXsJXErL3z6ePOGTWn31EpH+Crj6xyNuE7TLJ9/7hSPa5uP27z5
	 IsmpHdeayGlxUNBXxqCmJy6sI4kGAc/vNH0BV5X1E69xwmHCUcYZrHsL2ltidHqPGXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z12uMfCi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.201
Received: from mail-qk2-f9.google.com (mail-qk2-f9.google.com [74.125.230.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A55A4606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A55A4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z12uMfCi
Received: by mail-qk2-f9.google.com with SMTP id af79cd13be357-934956d1044so825040185a.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:29:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796300954; cv=none;
        d=google.com; s=arc-20260327;
        b=lYMCZ3xxukmi/gaC0GXkmM7vnhbxRby5WckONqvX5ELRAjPrdp0fyT9rCywVdq1V6W
         m8PNYo35r9RgOVbcGYsQdn6F24ty2sdw/V1vE52SyBA1oNnXNAJyGOR7UtGwMTxm7fCv
         rGwonB5LJ3CBo8H5omggm12MilxnIpxGUa1FDgZU6c/cvhSHjWuXmgcvOUqnTx/hAaBT
         h1vvTjhBstCdeAV2q1qoeAeKhHlRT4MSTEUUvs3AUtC8q2GUHc0bT7mNEsrFiASxlCV1
         ua8k4oAkPmG94vcs7t1aSfs2EW4fLy4YuMff2trIHvz2U1ki9cqTENmvjZRYAeyGvBKd
         PVMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=OSek+lsgfesYuK/thRGQ4nh4JnMa3171j+p0zprHC6g=;
        fh=V9AeBafJgTW96HdC48wsxGAfd7Fe9P2uAL8tLCjpUN4=;
        b=R9gUzJg84V6uv1JfJ2celRE+Pv3EwLorKV7xSqPIXgq0QKuN03qYA7DoSzsLGzgHtN
         fKhwt03hEaew+CIjL9PYh7D8YMkJhNK703McB8aFYxh5klTZev7rJFQSNwcGNkFhp/+X
         tFmdym2AuHSlU24bVNCdS2Ebqeb/hCo0KGbajzm4rmZ51GtEPg9RtcKFGpU+fY6FuDWU
         zoH4Z86/Tgd++Me2kqsJ5cZjmxV2FDd1dju76fndSh+7UESiO1GLPkr06tE3ZM5ukRee
         ywm1MPnKRyRT075jPuEQNopBlRi95gUtbzT8vhATUF0g7vLgsxibkDCzIeL4ZJ5sKTzY
         J22A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796300954; x=1796905754; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=OSek+lsgfesYuK/thRGQ4nh4JnMa3171j+p0zprHC6g=;
        b=Z12uMfCixi39qhe9tS5nCPSUXotNuDwMW8DWQy5YermOgy46moFlwVasmyBWOsjO3w
         +2Uy70mgUkWF9t3oYlpmVtwB9mOeyqHtdyr/nDiRMs2np0G1RrgvKU+V8XOvPKzd6Qdh
         BDTpNca//abikSB6K1dNmwWKhqySoSz2EFvO6NVDtFKOkS+ofSD4oB7ufu0w0nCa3pwA
         gmK5Czxkyz9w4jXlpF8HR8A1a+C2r1eZorUyOpv+eudf3X3Cn364bjo3K8SCKbC5i2qA
         S1Q6Z4wAZ+fZbIiUgFtazkGv108OFqRreP/FS1czKA8+dvyOkzJRBevLL2ogRVQ5Q2fc
         1Tng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300954; x=1796905754;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OSek+lsgfesYuK/thRGQ4nh4JnMa3171j+p0zprHC6g=;
        b=D+piTOnDpKnZYsE9eXxHfKV9cTvyJ3QJshZTXYkHoelCCxQNnlj/LAyVLMgRA8L4+h
         QFHZgrzxkWvwSv+3CDm9ht1T3NuPaXx5GabUQHeIhSRGtQL98m86mRdBjAJ8MnCj8ouL
         otIsezP5IXk+IBbCXytVRNIcBC2+dtwdL60kmDDo1xIWS/Jkg+wfVH3sBbAOhfVze1uz
         kRESv172I0oT+xvn4AVDYuKwgqGfPVTvYZuLys5g/wi2CZbeaPrD+n6XjBQfElWlOGhV
         4yhy9+ZsjjvB9HYD7rfNckpRdGtdxeFTYvs7nTQXkWZGPdyZA8Y+cc3FnjKv9/KbUkH+
         Ra+g==
X-Gm-Message-State: APuU4Z9ofgAZEWrfQZXNkik69oPFlA9W37X4XIAz7OlpfyYfyboDiTSi
	o1CsajrvTRbzbcOzWepbIAsuJphqL8s6FFdtT27dyKV/JYmwwVnVM/uREhuZD/hwP2gUUFY9dnh
	yRE3FchMMrM6pKZRYsrRgvCCjQivseyQVfEzG/K0=
X-Gm-Gg: AZFdTZd6Z3oNwBu76mKTYhSrq1iJC174VAuGAnO3+uHzeBbmmci1X8lvduccvRh3/gn
	jAL1N5X/riPXbgyHiZ8+xztlhcFIf4luI5dyxcy0gRouUp/sdPbXTQdAqrXkT8AiFGeG8jLGr65
	ZNnEtKnSTITUv9+rzghOgdz5y8+2yB8ggrUega1zvuQ50vgprzvTgLJrTdoXdUbbv1X+Cbi6Qcr
	rULUM90bXMw0olS5h487qoBFF44ObPhXAzlsK6eE6Ja0d2qum8aKkusdTW+SZt7YGLpppdreI73
	/aVkoCHHstl6VXtXHiez3GI4SyuzqvkK/++7FNugs7CL2gMKapyyq9BmYb3AyHpQcN8nT6iaDSG
	DJ6elHeE/6av7peRxFhrdeBlNkDM1TFDZcbxBmChClgrXi3Pm4n467PS4pSXZdCKMl6NcSLVaLT
	Ud31mBAW+ErQ1gDIrGXVNGu+XLxp8=
X-Received: by 2002:a05:6214:410e:b0:921:d74a:c61a with SMTP id
 6a1803df08f44-921d74acb1fmr20510996d6.49.1796300954127; Thu, 03 Dec 2026
 04:29:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Amit Choudhary <amitchoudhary0523@gmail.com>
Date: Thu, 3 Dec 2026 17:59:01 +0530
X-Gm-Features: Aa3M54rxbIcUqI-QIlpIj2t_-QRAuboe4wWR5mfh6WFvZq1XwyVGsSHMlT_LR2c
Message-ID: <CAFf+5zhEgQJpSq-9rRCqbRfFYx_Es10dcp-hz0wxwxUpo=judA@mail.gmail.com>
Subject: All C++ data structures (except vector) in one C library (Six Files:
 generic_doubly_linked_list_library.c, generic_doubly_linked_list_library.h,
 test_generic_doubly_linked_list_library_as_list.c, test_generic_doubly_linked_list_library_as_map.c,
 compile_all.sh, and ReadMe.txt).
To: linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

All C++ data structures (except vector) in one C library (Six Files:
generic_doubly_linked_list_library.c,
generic_doubly_linked_list_library.h,
test_generic_doubly_linked_list_library_as_map.c,
test_generic_doubly_linked_list_library_as_list.c, compile_all.sh, and
ReadMe.txt).

----
"generic_doubly_linked_list_library.c" can be used as a C++ STL list,
map, set, stack, queue, deque, multimap, multiset, unordered_map,
unordered_set, unordered_multimap, and unordered_multiset (basically,
as all C++ STL data structures except vector).
----

-------------------------------------
generic_doubly_linked_list_library.c
-------------------------------------

/*
 * License:
 *
 * This file has been released under "unlicense" license
 * (https://unlicense.org).
 *
 * This is free and unencumbered software released into the public domain.
 *
 * Anyone is free to copy, modify, publish, use, compile, sell, or distribute
 * this software, either in source code form or as a compiled binary, for any
 * purpose, commercial or non-commercial, and by any means.
 *
 * For more information about this license, please visit - https://unlicense.org
 */

/*
 * Author: Amit Choudhary
 * Email: amitchoudhary0523 AT gmail DOT com
 */

/*
 * Short description of this library:
 *
 * This library/file (generic_doubly_linked_list_library.c) can be used as a
 * C++ STL list, map, set, stack, queue, deque, multimap, multiset,
 * unordered_map, unordered_set, unordered_multimap, and unordered_multiset
 * (basically, as all C++ STL data structures except vector).
 *
 * For using this library as different C++ STL data structures you have to use
 * different combinations of functions provided in this library. This library
 * has only 20 functions (including 3 static functions).
 *
 * Some pseudocode is given in ReadMe.txt as to how to use this library as a
 * list, map, set, etc.
 */

#include "generic_doubly_linked_list_library.h"

#include <stdlib.h>
#include <string.h>

static struct element *gdlll_create_standalone_element(void *data_ptr,
                                                       long data_size);
static void gdlll_remove_element_from_list(struct gdll_container *gdllc_ptr,
                                           struct element *elem_ptr);
static void gdlll_insert_element_before_element(
                            struct gdll_container *gdllc_ptr,
                            struct element *elem_to_insert_ptr,
                            struct element *elem_before_which_to_insert_ptr);

struct gdll_container *gdlll_init_gdll_container(
                            void *function_ptr_to_call_before_deleting_data)
{

    struct gdll_container *gdllc_ptr = calloc(1, sizeof(*gdllc_ptr));

    if (!gdllc_ptr)
        return NULL;

    gdllc_ptr->first = NULL;
    gdllc_ptr->last = NULL;
    gdllc_ptr->total_number_of_elements = 0;
    gdllc_ptr->call_function_before_deleting_data =
                                    function_ptr_to_call_before_deleting_data;

    return gdllc_ptr;

} // end of gdlll_init_gdll_container() function

long gdlll_get_total_number_of_elements_in_gdll_container(
                                            struct gdll_container *gdllc_ptr)
{

    if (!gdllc_ptr) {
        return 0;
    }

    return (gdllc_ptr->total_number_of_elements);

} // end of gdlll_get_total_number_of_elements_in_gdll_container() function

int gdlll_add_element_to_front(struct gdll_container *gdllc_ptr, void *data_ptr,
                               long data_size)
{

    struct element *elem_ptr = NULL;

    if (!gdllc_ptr) {
        return GDLLL_GDLLC_PTR_IS_NULL;
    }

    if (!data_ptr) {
        return GDLLL_DATA_PTR_IS_NULL;
    }

    if (data_size <= 0) {
        return GDLLL_DATA_SIZE_IS_INVALID;
    }

    elem_ptr = gdlll_create_standalone_element(data_ptr, data_size);

    if (!elem_ptr) {
        return GDLLL_NO_MEMORY;
    }

    if (gdllc_ptr->first == NULL) {
        gdllc_ptr->first = elem_ptr;
        gdllc_ptr->last = elem_ptr;
    } else {
        elem_ptr->next = gdllc_ptr->first;
        elem_ptr->next->prev = elem_ptr;
        gdllc_ptr->first = elem_ptr;
    }

    gdllc_ptr->total_number_of_elements =
                                    gdllc_ptr->total_number_of_elements + 1;

    return GDLLL_SUCCESS;

} // end of gdlll_add_element_to_front() function

int gdlll_add_element_to_back(struct gdll_container *gdllc_ptr, void *data_ptr,
                              long data_size)
{

    struct element *elem_ptr = NULL;

    if (!gdllc_ptr) {
        return GDLLL_GDLLC_PTR_IS_NULL;
    }

    if (!data_ptr) {
        return GDLLL_DATA_PTR_IS_NULL;
    }

    if (data_size <= 0) {
        return GDLLL_DATA_SIZE_IS_INVALID;
    }

    elem_ptr = gdlll_create_standalone_element(data_ptr, data_size);

    if (!elem_ptr) {
        return GDLLL_NO_MEMORY;
    }

    if (gdllc_ptr->first == NULL) {
        gdllc_ptr->first = elem_ptr;
        gdllc_ptr->last = elem_ptr;
    } else {
        gdllc_ptr->last->next = elem_ptr;
        elem_ptr->prev = gdllc_ptr->last;
        gdllc_ptr->last = elem_ptr;
    }

    gdllc_ptr->total_number_of_elements =
                                    gdllc_ptr->total_number_of_elements + 1;

    return GDLLL_SUCCESS;

} // end of gdlll_add_element_to_back() function

int gdlll_add_element_sorted_ascending(struct gdll_container *gdllc_ptr,
                                       void *data_ptr, long data_size,
                                       compare_elements_function comp_func)
{

    struct element *elem_ptr = NULL;

    if (!gdllc_ptr) {
        return GDLLL_GDLLC_PTR_IS_NULL;
    }

    if (!data_ptr) {
        return GDLLL_DATA_PTR_IS_NULL;
    }

    if (data_size <= 0) {
        return GDLLL_DATA_SIZE_IS_INVALID;
    }

    if (!comp_func) {
        return GDLLL_COMPARE_ELEMENTS_FUNC_PTR_IS_NULL;
    }

    elem_ptr = gdlll_create_standalone_element(data_ptr, data_size);

    if (!elem_ptr) {
        return GDLLL_NO_MEMORY;
    }

    if (gdllc_ptr->first == NULL) {
        gdllc_ptr->first = elem_ptr;
        gdllc_ptr->last = elem_ptr;
    } else {
        struct element *temp = gdllc_ptr->first;
        while ((temp) &&
               (comp_func(elem_ptr->data_ptr, elem_ptr->data_size,
                          temp->data_ptr, temp->data_size) > 0)) {
            temp = temp->next;
        }
        // insert elem_ptr before temp
        gdlll_insert_element_before_element(gdllc_ptr, elem_ptr, temp);
    }

    gdllc_ptr->total_number_of_elements =
                                    gdllc_ptr->total_number_of_elements + 1;

    return GDLLL_SUCCESS;

} // end of gdlll_add_element_sorted_ascending() function

int gdlll_add_element_sorted_descending(struct gdll_container *gdllc_ptr,
                                        void *data_ptr, long data_size,
                                        compare_elements_function comp_func)
{

    struct element *elem_ptr = NULL;

    if (!gdllc_ptr) {
        return GDLLL_GDLLC_PTR_IS_NULL;
    }

    if (!data_ptr) {
        return GDLLL_DATA_PTR_IS_NULL;
    }

    if (data_size <= 0) {
        return GDLLL_DATA_SIZE_IS_INVALID;
    }

    if (!comp_func) {
        return GDLLL_COMPARE_ELEMENTS_FUNC_PTR_IS_NULL;
    }

    elem_ptr = gdlll_create_standalone_element(data_ptr, data_size);

    if (!elem_ptr) {
        return GDLLL_NO_MEMORY;
    }

    if (gdllc_ptr->first == NULL) {
        gdllc_ptr->first = elem_ptr;
        gdllc_ptr->last = elem_ptr;
    } else {
        struct element *temp = gdllc_ptr->first;
        while ((temp) &&
               (comp_func(elem_ptr->data_ptr, elem_ptr->data_size,
                          temp->data_ptr, temp->data_size) < 0)) {
            temp = temp->next;
        }
        // insert elem_ptr before temp
        gdlll_insert_element_before_element(gdllc_ptr, elem_ptr, temp);
    }

    gdllc_ptr->total_number_of_elements =
                                    gdllc_ptr->total_number_of_elements + 1;

    return GDLLL_SUCCESS;

} // end of gdlll_add_element_sorted_descending() function

struct element *gdlll_get_front_element(struct gdll_container *gdllc_ptr)
{

    struct element *temp = NULL;

    if (!gdllc_ptr) {
        return NULL;
    }

    if (gdllc_ptr->total_number_of_elements == 0) {
        return NULL;
    }

    temp = gdllc_ptr->first;

    gdlll_remove_element_from_list(gdllc_ptr, gdllc_ptr->first);

    gdllc_ptr->total_number_of_elements =
                                    gdllc_ptr->total_number_of_elements - 1;

    return temp;

} // end of gdlll_get_front_element() function

struct element *gdlll_get_last_element(struct gdll_container *gdllc_ptr)
{

    struct element *temp = NULL;

    if (!gdllc_ptr) {
        return NULL;
    }

    if (gdllc_ptr->total_number_of_elements == 0) {
        return NULL;
    }

    temp = gdllc_ptr->last;

    gdlll_remove_element_from_list(gdllc_ptr, gdllc_ptr->last);

    gdllc_ptr->total_number_of_elements =
                                    gdllc_ptr->total_number_of_elements - 1;

    return temp;

} // end of gdlll_get_last_element() function

struct element *gdlll_get_matching_element(struct gdll_container *gdllc_ptr,
                                           void *data_ptr, long data_size,
                                           compare_elements_function comp_func)
{

    struct element *matching_elem_ptr = NULL;

    if (!gdllc_ptr) {
        return NULL;
    }

    if (!data_ptr) {
        return NULL;
    }

    if (data_size <= 0) {
        return NULL;
    }

    if (!comp_func) {
        return NULL;
    }

    if (gdllc_ptr->total_number_of_elements == 0) {
        return NULL;
    }

    matching_elem_ptr = gdlll_find_matching_element(gdllc_ptr, data_ptr,
                                                    data_size, comp_func);

    if (matching_elem_ptr == NULL) {
        return NULL;
    }

    gdlll_remove_element_from_list(gdllc_ptr, matching_elem_ptr);

    gdllc_ptr->total_number_of_elements =
                                    gdllc_ptr->total_number_of_elements - 1;

    return matching_elem_ptr;

} // end of gdlll_get_matching_element() function

// This function doesn't check the validity of its arguments. It is the
// responsibility of the calling function to check the arguments it is passing
// to this function.
static struct element *gdlll_create_standalone_element(void *data_ptr,
                                                       long data_size)
{
    struct element *elem_ptr = NULL;

    elem_ptr = calloc(1, sizeof(*elem_ptr));
    if (!elem_ptr) {
        return NULL;
    }

    elem_ptr->data_ptr = calloc(1, (size_t)(data_size));
    if (!(elem_ptr->data_ptr)) {
        free(elem_ptr);
        return NULL;
    }

    memmove(elem_ptr->data_ptr, data_ptr, (size_t)(data_size));
    elem_ptr->data_size = data_size;

    elem_ptr->prev = NULL;
    elem_ptr->next = NULL;

    return elem_ptr;

} // end of gdlll_create_standalone_element() function

// This function doesn't check the validity of its arguments. It is the
// responsibility of the calling function to check the arguments it is passing
// to this function. This function just removes the element from the list,
// it doesn't decrement total_number_of_elements by 1. Decrementing has to be
// done in the calling function. This function should not be called if the
// number of elements in the container is 0. The calling function should first
// check whether the number of elements in the container is 0 or not.
static void gdlll_remove_element_from_list(struct gdll_container *gdllc_ptr,
                                           struct element *elem_ptr)
{

    if (elem_ptr == gdllc_ptr->first) {
        gdllc_ptr->first = elem_ptr->next;
        if (gdllc_ptr->first == NULL) {
            gdllc_ptr->last = NULL;
        } else {
            gdllc_ptr->first->prev = NULL;
        }
    } else if (elem_ptr == gdllc_ptr->last) {
        gdllc_ptr->last = elem_ptr->prev;
        if (gdllc_ptr->last == NULL) {
            gdllc_ptr->first = NULL;
        } else {
            gdllc_ptr->last->next = NULL;
        }
    } else {
        elem_ptr->prev->next = elem_ptr->next;
        elem_ptr->next->prev = elem_ptr->prev;
    }

    elem_ptr->prev = NULL;
    elem_ptr->next = NULL;

} // end of gdlll_remove_element_from_list() function

// This function doesn't check the validity of its arguments. It is the
// responsibility of the calling function to check the arguments it is passing
// to this function. This function just inserts the element in the list at the
// appropriate place, it doesn't increment total_number_of_elements by 1.
// Incrementing has to be done in the calling function. This function should not
// be called if the number of elements in the container is 0. The calling
// function should first check whether the number of elements in the container
// is 0 or not.
static void gdlll_insert_element_before_element(
                                            struct gdll_container *gdllc_ptr,
                                          struct element *elem_to_insert_ptr,
                             struct element *elem_before_which_to_insert_ptr)
{

    if (elem_before_which_to_insert_ptr == NULL) {

        // add elem_to_insert_ptr to back
        gdllc_ptr->last->next = elem_to_insert_ptr;
        elem_to_insert_ptr->prev = gdllc_ptr->last;
        gdllc_ptr->last = elem_to_insert_ptr;

    } else if (elem_before_which_to_insert_ptr == gdllc_ptr->first) {

        // add elem_to_insert_ptr to front
        elem_to_insert_ptr->next = gdllc_ptr->first;
        elem_to_insert_ptr->next->prev = elem_to_insert_ptr;
        gdllc_ptr->first = elem_to_insert_ptr;

    } else {

        // insert elem_to_insert_ptr before elem_before_which_to_insert_ptr
        elem_to_insert_ptr->next = elem_before_which_to_insert_ptr;
        elem_to_insert_ptr->prev = elem_before_which_to_insert_ptr->prev;
        elem_before_which_to_insert_ptr->prev = elem_to_insert_ptr;
        elem_to_insert_ptr->prev->next = elem_to_insert_ptr;

    }

} // end of gdlll_insert_element_before_element() function

struct element *gdlll_find_matching_element(struct gdll_container *gdllc_ptr,
                                            void *data_ptr, long data_size,
                                            compare_elements_function comp_func)
{

    struct element *temp = NULL;

    if (!gdllc_ptr) {
        return NULL;
    }

    if (!data_ptr) {
        return NULL;
    }

    if (data_size <= 0) {
        return NULL;
    }

    if (!comp_func) {
        return NULL;
    }

    if (gdllc_ptr->total_number_of_elements == 0) {
        return NULL;
    }

    temp = gdllc_ptr->first;

    while ((temp) &&
           (comp_func(data_ptr, data_size, temp->data_ptr, temp->data_size)
                                                                    != 0)) {
        temp = temp->next;
    }

    return temp;

} // end of gdlll_find_matching_element() function

int gdlll_replace_data_in_matching_element(struct gdll_container *gdllc_ptr,
                                         void *old_data_ptr, long old_data_size,
                                         void *new_data_ptr, long new_data_size,
                                         compare_elements_function comp_func)
{

    struct element *matching_elem_ptr = NULL;
    void *temp_data_ptr = NULL;

    if (!gdllc_ptr) {
        return GDLLL_GDLLC_PTR_IS_NULL;
    }

    if (!old_data_ptr) {
        return GDLLL_DATA_PTR_IS_NULL;
    }

    if (old_data_size <= 0) {
        return GDLLL_DATA_SIZE_IS_INVALID;
    }

    if (!new_data_ptr) {
        return GDLLL_DATA_PTR_IS_NULL;
    }

    if (new_data_size <= 0) {
        return GDLLL_DATA_SIZE_IS_INVALID;
    }

    if (!comp_func) {
        return GDLLL_COMPARE_ELEMENTS_FUNC_PTR_IS_NULL;
    }

    if (gdllc_ptr->total_number_of_elements == 0) {
        return GDLLL_CONTAINER_IS_EMPTY;
    }

    matching_elem_ptr = gdlll_find_matching_element(gdllc_ptr, old_data_ptr,
                                                    old_data_size, comp_func);

    if (matching_elem_ptr == NULL) {
        return GDLLL_MATCHING_ELEMENT_NOT_FOUND;
    }

    temp_data_ptr = calloc(1, (size_t)(new_data_size));
    if (!temp_data_ptr) {
        return GDLLL_NO_MEMORY;
    }

    // Now, call the call_function_before_deleting_data() for 'data_ptr' of the
    // matching element and then free the 'data_ptr' of the matching element
    if (gdllc_ptr->call_function_before_deleting_data) {
        gdllc_ptr->call_function_before_deleting_data(
                                                matching_elem_ptr->data_ptr);
    }
    free(matching_elem_ptr->data_ptr);

    matching_elem_ptr->data_ptr = temp_data_ptr;
    memmove(matching_elem_ptr->data_ptr, new_data_ptr, (size_t)(new_data_size));
    matching_elem_ptr->data_size = new_data_size;

    return GDLLL_SUCCESS;

} // end of gdlll_replace_data_in_matching_element() function

void gdlll_delete_front_element(struct gdll_container *gdllc_ptr)
{

    struct element *temp_elem_ptr = NULL;

    if (!gdllc_ptr) {
        return;
    }

    temp_elem_ptr = gdllc_ptr->first;

    if (temp_elem_ptr) {
        gdlll_remove_element_from_list(gdllc_ptr, temp_elem_ptr);
        gdlll_delete_standalone_element(gdllc_ptr, temp_elem_ptr);
        gdllc_ptr->total_number_of_elements =
                                    gdllc_ptr->total_number_of_elements - 1;
    }

    return;

} // end of gdlll_delete_front_element() function

void gdlll_delete_last_element(struct gdll_container *gdllc_ptr)
{

    struct element *temp_elem_ptr = NULL;

    if (!gdllc_ptr) {
        return;
    }

    temp_elem_ptr = gdllc_ptr->last;

    if (temp_elem_ptr) {
        gdlll_remove_element_from_list(gdllc_ptr, temp_elem_ptr);
        gdlll_delete_standalone_element(gdllc_ptr, temp_elem_ptr);
        gdllc_ptr->total_number_of_elements =
                                    gdllc_ptr->total_number_of_elements - 1;
    }

    return;

} // end of gdlll_delete_last_element() function

void gdlll_delete_matching_element(struct gdll_container *gdllc_ptr,
                                   void *data_ptr, long data_size,
                                   compare_elements_function comp_func)
{

    struct element *matching_elem_ptr = NULL;

    if (!gdllc_ptr) {
        return;
    }

    if (!data_ptr) {
        return;
    }

    if (data_size <= 0) {
        return;
    }

    if (!comp_func) {
        return;
    }

    if (gdllc_ptr->total_number_of_elements == 0) {
        return;
    }

    matching_elem_ptr = gdlll_find_matching_element(gdllc_ptr, data_ptr,
                                                    data_size, comp_func);

    if (matching_elem_ptr == NULL) {
        return;
    }

    gdlll_remove_element_from_list(gdllc_ptr, matching_elem_ptr);
    gdlll_delete_standalone_element(gdllc_ptr, matching_elem_ptr);
    gdllc_ptr->total_number_of_elements =
                                    gdllc_ptr->total_number_of_elements - 1;

    return;

} // end of gdlll_delete_matching_element() function

void gdlll_delete_standalone_element(struct gdll_container *gdllc_ptr,
                                     struct element *element_to_delete)
{

    if (!gdllc_ptr) {
        return;
    }

    if (!element_to_delete) {
        return;
    }

    // Call the call_function_before_deleting_data() for 'data_ptr' of
    // 'element_to_delete' and then free the 'data_ptr' of 'element_to_delete'.
    // Then free the 'element_to_delete'.
    if (gdllc_ptr->call_function_before_deleting_data) {
        gdllc_ptr->call_function_before_deleting_data(
                                                element_to_delete->data_ptr);
    }

    free(element_to_delete->data_ptr);

    free(element_to_delete);

    return;

} // end of gdlll_delete_standalone_element() function

void gdlll_delete_all_elements_in_gdll_container(
                                            struct gdll_container *gdllc_ptr)
{

    struct element *temp_elem_ptr = NULL;

    if (!gdllc_ptr) {
        return;
    }

    if (gdllc_ptr->total_number_of_elements == 0) {
        return;
    }

    temp_elem_ptr = gdllc_ptr->first;

    while (temp_elem_ptr) {
        gdlll_delete_front_element(gdllc_ptr);
        temp_elem_ptr = gdllc_ptr->first;
    }

    return;

} // end of gdlll_delete_all_elements_in_gdll_container() function

void gdlll_delete_gdll_container(struct gdll_container *gdllc_ptr)
{

    if (!gdllc_ptr) {
        return;
    }

    gdlll_delete_all_elements_in_gdll_container(gdllc_ptr);

    free(gdllc_ptr);

    return;

} // end of gdlll_delete_gdll_container() function

-------------------------------------
generic_doubly_linked_list_library.h
-------------------------------------

/*
 * License:
 *
 * This file has been released under "unlicense" license
 * (https://unlicense.org).
 *
 * This is free and unencumbered software released into the public domain.
 *
 * Anyone is free to copy, modify, publish, use, compile, sell, or distribute
 * this software, either in source code form or as a compiled binary, for any
 * purpose, commercial or non-commercial, and by any means.
 *
 * For more information about this license, please visit - https://unlicense.org
 */

/*
 * Author: Amit Choudhary
 * Email: amitchoudhary0523 AT gmail DOT com
 */

/*
 * Short description of this library:
 *
 * The library/file (generic_doubly_linked_list_library.c) can be used as a
 * C++ STL list, map, set, stack, queue, deque, multimap, multiset,
 * unordered_map, unordered_set, unordered_multimap, and unordered_multiset
 * (basically, as all C++ STL data structures except vector).
 *
 * For using this library as different C++ STL data structures you have to use
 * different combinations of functions provided in this library. This library
 * has only 20 functions (including 3 static functions).
 *
 * Some pseudocode is given in ReadMe.txt as to how to use this library as a
 * list, map, set, etc.
 */

#ifndef _GENERIC_DOUBLY_LINKED_LIST_LIBRARY_H_
#define _GENERIC_DOUBLY_LINKED_LIST_LIBRARY_H_

// gdlll means generic doubly linked list library.
// gdllc means generic doubly linked list container.
// gdll means generic doubly linked list.

// Everything happened successfully.
#define GDLLL_SUCCESS 0

// 'gdllc_ptr' argument is NULL.
#define GDLLL_GDLLC_PTR_IS_NULL -1

// 'data_ptr' argument is NULL.
#define GDLLL_DATA_PTR_IS_NULL -2

// 'data_size' argument is <= 0.
#define GDLLL_DATA_SIZE_IS_INVALID -3

// There are no elements in the container.
#define GDLLL_CONTAINER_IS_EMPTY -4

// No memory available.
#define GDLLL_NO_MEMORY -5

// Matching element was not found in the list.
#define GDLLL_MATCHING_ELEMENT_NOT_FOUND -6

// The function pointer given by the user for comparing elements is NULL.
#define GDLLL_COMPARE_ELEMENTS_FUNC_PTR_IS_NULL -7

// This is used only for initializing error variables.
#define GDLLL_ERROR_INIT_VALUE -100

struct element
{
    void *data_ptr;
    long data_size;
    struct element *prev;
    struct element *next;
};

/*
 * The user needs to give a function pointer to compare elements in some
 * functions of this library. Below is the signature of the elements comparator
 * function.
 *
 * The return value of this function should be -1 if 'first' is less than the
 * 'second', 0 if 'first' is equal to the 'second', and 1 if 'first' is greater
 * than the 'second'.
 */
typedef int (*compare_elements_function)(void *first_data_ptr,
                                         long first_data_size,
                                         void *second_data_ptr,
                                         long second_data_size);

struct gdll_container
{
    struct element *first;
    struct element *last;
    long total_number_of_elements;
    // This function pointer will be called before freeing 'data_ptr' member of
    // the element structure. This will be needed if the user has allocated some
    // memory in 'data_ptr' and the user wants to free it before the 'data_ptr'
    // member is freed by this library. So, if the user has a need for it then
    // the user can give a valid function pointer to call when initializing this
    // library (by calling the function 'gdlll_init_gdll_container'). The user
    // may also give NULL function pointer if the user doesn't need this
    // functionality.
    void (*call_function_before_deleting_data)(void *data_ptr);
};

struct gdll_container *gdlll_init_gdll_container(
                            void *function_ptr_to_call_before_deleting_data);

// If gdllc_ptr is NULL, then this function returns 0
long gdlll_get_total_number_of_elements_in_gdll_container(
                                            struct gdll_container *gdllc_ptr);

int gdlll_add_element_to_front(struct gdll_container *gdllc_ptr, void *data_ptr,
                               long data_size);

int gdlll_add_element_to_back(struct gdll_container *gdllc_ptr, void *data_ptr,
                              long data_size);

int gdlll_add_element_sorted_ascending(struct gdll_container *gdllc_ptr,
                                       void *data_ptr, long data_size,
                                       compare_elements_function comp_func);

int gdlll_add_element_sorted_descending(struct gdll_container *gdllc_ptr,
                                        void *data_ptr, long data_size,
                                        compare_elements_function comp_func);

// All gdlll_get_* functions remove the element from the list and then return
// the element. If there are no elements in the container then NULL is returned.
struct element *gdlll_get_front_element(struct gdll_container *gdllc_ptr);

struct element *gdlll_get_last_element(struct gdll_container *gdllc_ptr);

struct element *gdlll_get_matching_element(struct gdll_container *gdllc_ptr,
                                           void *data_ptr, long data_size,
                                           compare_elements_function comp_func);

// Function gdlll_find_matching_element() returns the element without removing
// it from the list. If there are no elements in the container then NULL is
// returned.
struct element *gdlll_find_matching_element(struct gdll_container *gdllc_ptr,
                                            void *data_ptr, long data_size,
                                           compare_elements_function comp_func);

int gdlll_replace_data_in_matching_element(struct gdll_container *gdllc_ptr,
                                         void *old_data_ptr, long old_data_size,
                                         void *new_data_ptr, long new_data_size,
                                         compare_elements_function comp_func);

void gdlll_delete_front_element(struct gdll_container *gdllc_ptr);

void gdlll_delete_last_element(struct gdll_container *gdllc_ptr);

void gdlll_delete_matching_element(struct gdll_container *gdllc_ptr,
                                   void *data_ptr, long data_size,
                                   compare_elements_function comp_func);

void gdlll_delete_standalone_element(struct gdll_container *gdllc_ptr,
                                     struct element *element_to_delete);

void gdlll_delete_all_elements_in_gdll_container(
                                            struct gdll_container *gdllc_ptr);

void gdlll_delete_gdll_container(struct gdll_container *gdllc_ptr);

#endif

--------------------------------------------------
test_generic_doubly_linked_list_library_as_list.c
--------------------------------------------------

/*
 * License:
 *
 * This file has been released under "unlicense" license
 * (https://unlicense.org).
 *
 * This is free and unencumbered software released into the public domain.
 *
 * Anyone is free to copy, modify, publish, use, compile, sell, or distribute
 * this software, either in source code form or as a compiled binary, for any
 * purpose, commercial or non-commercial, and by any means.
 *
 * For more information about this license, please visit - https://unlicense.org
 */

/*
 * Author: Amit Choudhary
 * Email: amitchoudhary0523 AT gmail DOT com
 */

#include "generic_doubly_linked_list_library.h"

#include <stdio.h>

// function prototype for gcc flag -Werror-implicit-function-declaration
static int compare(void *first_data_ptr, long first_data_size,
                  void *second_data_ptr, long second_data_size);

static int compare(void *first_data_ptr, long first_data_size,
                  void *second_data_ptr, long second_data_size)
{
    long i = *(long *)(first_data_ptr);
    long j = *(long *)(second_data_ptr);

    if (i < j) {
        return -1;
    } else if (i == j) {
        return 0;
    } else {
        return 1;
    }

} // end of function compare()

int main (void)
{

    int c = 0;
    long i = 0;
    long count = 5;
    struct element *elem = NULL;

    struct gdll_container * gc = gdlll_init_gdll_container(NULL);

    printf("\n");

    printf("---------------------------------------------------\n");
    printf("Please input the data.\n");
    printf("You will be asked to input the data for %ld elements.\n", count);
    printf("The list elements will be stored in \"DESCENDING\" order.\n");
    printf("---------------------------------------------------\n");

    while (count-- > 0) {
        i = -1;
        printf("\n");
        printf("Please enter a valid integer (input is not checked): ");
        scanf("%ld", &i);
        // discard extra characters from stdin
        while ((c = getchar()) && (c != '\n') && (c != EOF));
        gdlll_add_element_sorted_descending(gc, &i, sizeof(i), compare);
    }

    printf("\n\n");

    printf("Total number of elements in the list = %ld\n\n",
                gdlll_get_total_number_of_elements_in_gdll_container(gc));

    printf("------------------------------\n");
    printf("Printing values from the list:\n");
    printf("------------------------------\n");

    elem = gdlll_get_front_element(gc);
    while (elem != NULL) {
        printf("%ld\n", *(long *)(elem->data_ptr));
        gdlll_delete_standalone_element(gc, elem);
        elem = gdlll_get_front_element(gc);
    }

    printf("\n");

    gdlll_delete_gdll_container(gc);

    return 0;

} // end of function main()

-------------------------------------------------
test_generic_doubly_linked_list_library_as_map.c
-------------------------------------------------

/*
 * License:
 *
 * This file has been released under "unlicense" license
 * (https://unlicense.org).
 *
 * This is free and unencumbered software released into the public domain.
 *
 * Anyone is free to copy, modify, publish, use, compile, sell, or distribute
 * this software, either in source code form or as a compiled binary, for any
 * purpose, commercial or non-commercial, and by any means.
 *
 * For more information about this license, please visit - https://unlicense.org
 */

/*
 * Author: Amit Choudhary
 * Email: amitchoudhary0523 AT gmail DOT com
 */

#include "generic_doubly_linked_list_library.h"

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define MAX_STR_SIZE 256
#define NUM_ELEMENTS 5

#define ASC  1 // ascending order.
#define DESC 2 // descending order. Any value other than 1 (ASC).

struct mymap {
    char *key_str;
    long val;
};

// function prototypes for gcc flag -Werror-implicit-function-declaration
static char *get_input_from_stdin_and_discard_extra_characters(char *str,
                                                               long size);
static int compare_elems(void *first_data_ptr, long first_data_size,
                         void *second_data_ptr, long second_data_size);
static void free_key_str(struct mymap *mm);
static void populate_map(struct gdll_container *gc, struct mymap *mm,
                         long count, int sorting_order);
static void print_key_and_value_without_removing_elements(
                                                    struct gdll_container *gc);
static void print_key_and_value_by_removing_elements(struct gdll_container *gc);
static void populate_and_print_map(struct gdll_container *gc, struct mymap *mm,
                                   long count, int sorting_order);

static char *get_input_from_stdin_and_discard_extra_characters(char *str,
                                                               long size)
{

    int c = 0;
    long i = 0;

    // If 'size' is 0 then this function will discard all input and return NULL.
    // No need to check 'str' if 'size' is 0.
    if (size == 0) {
        // discard all input
        while ((c = getchar()) && (c != '\n') && (c != EOF));
        return NULL;
    }

    if (str == NULL)
        return NULL;

    if (size < 0)
        return NULL;

    for (i = 0; i < (size - 1); i = i + 1) {

        c = getchar();

        if ((c == '\n') || (c == EOF)) {
            str[i] = 0;
            return str;
        }

        str[i] = (char)(c);

    } // end of for loop

    str[i] = 0;

    // discard rest of input
    while ((c = getchar()) && (c != '\n') && (c != EOF));

    return str;

} // end of function get_input_from_stdin_and_discard_extra_characters()

static int compare_elems(void *first_data_ptr, long first_data_size,
                         void *second_data_ptr, long second_data_size)
{

    if ((first_data_ptr == NULL) || (second_data_ptr == NULL)) {
        printf("Error: %s(): One or more arguments are NULL. Exiting..\n\n",
               __FUNCTION__);
        exit(1);
    }

    if (first_data_size < second_data_size) {
        return -1;
    } else if (first_data_size > second_data_size) {
        return 1;
    } else {
        return memcmp(((struct mymap *)(first_data_ptr))->key_str,
                      ((struct mymap *)(second_data_ptr))->key_str,
                      (size_t)(first_data_size));
    }

} // end of function compare_elems()

static void free_key_str(struct mymap *mm)
{

    if (mm == NULL) {
        printf("Error: %s(): Argument 'mm' is NULL.\n", __FUNCTION__);
        return;
    }

    //printf("DEBUG: Freeing key_str.\n");

    free(mm->key_str);

    return;

} // end of function free_key_str()

// populate the map
static void populate_map(struct gdll_container *gc, struct mymap *mm,
                         long count, int sorting_order)
{

    struct element *dup_elem = NULL;

    if ((gc == NULL) || (mm == NULL) || (count <= 0)) {
        printf("Error: %s(): One or more arguments are invalid.\n",
               __FUNCTION__);
        return;
    }

    printf("\n");

    printf("---------------------------------------------------\n");
    printf("Please input the data.\n");
    printf("You will be asked to input the data for %ld elements.\n", count);
    printf("The map elements will be stored in \"%s\" order of keys.\n",
            (sorting_order == ASC) ? "ASCENDING" : "DESCENDING");
    printf("---------------------------------------------------\n");

    while (count-- > 0) {

        printf("\n");

        // Don't free mm->key_str. It will be freed by your callback function
        // when the element will be deleted.
        mm->key_str = calloc(MAX_STR_SIZE, 1);
        if ((mm->key_str) == NULL) {
            printf("No memory..Exiting..\n\n");
            free(mm); // free it here as this one isn't in the library yet
            gdlll_delete_gdll_container(gc);
            exit(1);
        }

        mm->val = -1;

        printf("Please enter a valid string (key) (input is not checked): ");
        get_input_from_stdin_and_discard_extra_characters(mm->key_str,
                                                          MAX_STR_SIZE);
        printf("Please enter a valid integer (input is not checked): ");
        scanf("%ld", &(mm->val));
        get_input_from_stdin_and_discard_extra_characters(NULL, 0);
        dup_elem = gdlll_find_matching_element(gc, mm, sizeof(*mm),
                                               compare_elems);
        if (dup_elem == NULL) {
            if (sorting_order == ASC) {
                gdlll_add_element_sorted_ascending(gc, mm, sizeof(*mm),
                                                   compare_elems);
            } else {
                gdlll_add_element_sorted_descending(gc, mm, sizeof(*mm),
                                                    compare_elems);
            }
        } else { // if you want to replace the exisiting value of the key
            gdlll_replace_data_in_matching_element(gc, dup_elem->data_ptr,
                                 sizeof (*(struct mymap *)(dup_elem->data_ptr)),
                                 mm, sizeof(*mm), compare_elems);
        }

    } // end of while loop

    return;

} // end of function populate_map()

static void print_key_and_value_without_removing_elements(
                                                    struct gdll_container *gc)
{

    struct element *elem = NULL;
    struct mymap *elem_mm = NULL;

    if (gc == NULL) {
        printf("%s(): Argument 'gc' is NULL.\n", __FUNCTION__);
        return;
    }

    printf("\n");

    printf("--------------------------------------\n");
    printf("Printing keys and values from the map without removing the elements"
           " from the map.\n");
    printf("--------------------------------------\n");

    for (elem = gc->first; elem != NULL; elem=elem->next) {
        elem_mm = (struct mymap *)(elem->data_ptr);
        printf("key:%s, value:%ld\n", elem_mm->key_str, elem_mm->val);
    }

} // end of function print_key_and_value_without_removing_elements()

static void print_key_and_value_by_removing_elements(struct gdll_container *gc)
{

    struct element *elem = NULL;
    struct mymap *elem_mm = NULL;

    if (gc == NULL) {
        printf("%s(): Argument 'gc' is NULL.\n", __FUNCTION__);
        return;
    }

    printf("\n");

    printf("--------------------------------------\n");
    printf("Printing keys and values from the map by removing the elements"
           " from the map.\n");
    printf("--------------------------------------\n");

    elem = gdlll_get_front_element(gc);
    while (elem != NULL) {
        elem_mm = (struct mymap *)(elem->data_ptr);
        printf("key:%s, value:%ld\n", elem_mm->key_str, elem_mm->val);
        gdlll_delete_standalone_element(gc, elem);
        elem = gdlll_get_front_element(gc);
    }

} // end of function print_key_and_value_by_removing_elements()

static void populate_and_print_map(struct gdll_container *gc, struct mymap *mm,
                                   long count, int sorting_order)
{

    if ((gc == NULL) || (mm == NULL) || (count <= 0)) {
        printf("Error: %s(): One or more arguments are invalid.\n",
               __FUNCTION__);
        return;
    }

    // populate the map
    populate_map(gc, mm, count, sorting_order);

    printf("\n\n");

    printf("-------------------------------------------\n");
    printf("Total number of elements in the map = %ld\n",
            gdlll_get_total_number_of_elements_in_gdll_container(gc));
    printf("-------------------------------------------\n");

    // print all keys and values from the map without removing the elements
    // from the map
    print_key_and_value_without_removing_elements(gc);

    // print all keys and values from the map by removing the elements
    // from the map
    print_key_and_value_by_removing_elements(gc);

} // end of function populate_and_print_map()

int main (void)
{

    struct gdll_container *gc = NULL;
    struct mymap *mm = {0};
    long count = NUM_ELEMENTS;

    gc = gdlll_init_gdll_container(free_key_str);
    if (gc == NULL) {
        printf("No memory..Exiting..\n\n");
        exit(1);
    }

    // free 'mm' before exiting the program.
    mm = calloc(1, sizeof(*mm));
    if (mm == NULL) {
        printf("No memory..Exiting..\n\n");
        gdlll_delete_gdll_container(gc);
        exit(1);
    }

    // populate and print the map (in ascending order of keys)
    populate_and_print_map(gc, mm, count, ASC);

    printf("\n\n\n");

    // populate and print the map (in descending order of keys)
    populate_and_print_map(gc, mm, count, DESC);

    printf("\n");

    free(mm);

    gdlll_delete_gdll_container(gc);

    return 0;

} // end of function main()

---------------
compile_all.sh
---------------

#!/bin/bash

set -x

rm -f generic_doubly_linked_list_library.o
rm -f test_generic_doubly_linked_list_library_as_list.out
rm -f test_generic_doubly_linked_list_library_as_map.out

{ set +x; } 2>/dev/null

echo
set -x

gcc -c -Wall -Werror -Wextra -Wundef -Wunreachable-code -Winit-self
-Wparentheses -Wconversion -Wsign-conversion -Wsign-compare
-Werror-implicit-function-declaration -Wmissing-prototypes
-Wmissing-declarations -Wformat-security -Wno-unused-parameter
generic_doubly_linked_list_library.c

retval="$?"

rm -f generic_doubly_linked_list_library.o

{ set +x; } 2>/dev/null

if [ "$retval" -ne "0" ]; then
    exit;
fi

echo
set -x

gcc -Wall -Werror -Wextra -Wundef -Wunreachable-code -Winit-self
-Wparentheses -Wconversion -Wsign-conversion -Wsign-compare
-Werror-implicit-function-declaration -Wmissing-prototypes
-Wmissing-declarations -Wformat-security -Wno-unused-parameter
generic_doubly_linked_list_library.c
test_generic_doubly_linked_list_library_as_list.c -o
test_generic_doubly_linked_list_library_as_list.out

retval="$?"

{ set +x; } 2>/dev/null

if [ "$retval" -ne "0" ]; then
    exit;
fi

echo
set -x

gcc -Wall -Werror -Wextra -Wundef -Wunreachable-code -Winit-self
-Wparentheses -Wconversion -Wsign-conversion -Wsign-compare
-Werror-implicit-function-declaration -Wmissing-prototypes
-Wmissing-declarations -Wformat-security -Wno-unused-parameter
generic_doubly_linked_list_library.c
test_generic_doubly_linked_list_library_as_map.c -o
test_generic_doubly_linked_list_library_as_map.out

-----------
ReadMe.txt
-----------

"generic_doubly_linked_list_library.c" can be used as a C++ STL list, map, set,
stack, queue, deque, multimap, multiset, unordered_map, unordered_set,
unordered_multimap, and unordered_multiset (basically, as all C++ STL data
structures except vector).

For using this library as different C++ STL data structures you have to use
different combinations of functions provided in this library. This library has
only 20 functions (including 3 static functions).

So, now the developers don't need to write code for implementing data
structure(s) (like list, etc.), they can simply use this library and speed up
their development.

Another unique feature of this library is that it copies user's data into its
elements, so the user doesn't have to keep his/her copy of data around. User's
data safely resides in the elements. However, the library can't do deep copy
because it doesn't know whether the user data has pointers. So, the user can
free its top level data but the user should not free embedded pointers. These
embedded pointers will be freed by the user's callback function when an element
is getting deleted.

Example:

Let's say that you have a structure (as shown below) that you are storing in the
element.

struct mydata {
  char *str;
  int val;
}

struct mydata *md = malloc(sizeof(*md));
md->str = malloc(10);
gdlll_add_element_to_front(..., md, ...);
free(md);

Now, you can free 'md' but you should not free 'md->str'. 'md->str' will be
freed by calling your free function (function_ptr_to_call_before_deleting_data)
when the element is getting deleted. This function was provided by you when you
initialized the container:
gdlll_init_gdll_container(void *function_ptr_to_call_before_deleting_data).

I have uploaded the code of the C library (generic_doubly_linked_list_library.c)
and also the code of the test programs that show how to use this library as a
'sorted list' and as a 'map'.


----------------------------------------
The source files in this repository are:

generic_doubly_linked_list_library.c
generic_doubly_linked_list_library.h
test_generic_doubly_linked_list_library_as_list.c
test_generic_doubly_linked_list_library_as_map.c
----------------------------------------


----------------------------------------
The functions available in this library are:

gdlll_init_gdll_container()
gdlll_get_total_number_of_elements_in_gdll_container()
gdlll_add_element_to_front()
gdlll_add_element_to_back()
gdlll_add_element_sorted_ascending()
gdlll_add_element_sorted_descending()
gdlll_get_front_element()
gdlll_get_last_element()
gdlll_get_matching_element()
gdlll_find_matching_element()
gdlll_replace_data_in_matching_element()
gdlll_delete_front_element()
gdlll_delete_last_element()
gdlll_delete_matching_element()
gdlll_delete_standalone_element()
gdlll_delete_all_elements_in_gdll_container()
gdlll_delete_gdll_container()

/* static functions */
gdlll_create_standalone_element()
gdlll_remove_element_from_list()
gdlll_insert_element_before_element()
----------------------------------------


----------------------------------------
Some pseudocode for using this library as a 'list' is:

gdlll_add_element_to_front(...);
or,
gdlll_add_element_to_back(...);
...
...
elem = gdlll_get_front_element(...);
or,
elem = gdlll_get_last_element(...);
or,
elem = gdlll_get_matching_element(...);
----------------------------------------


----------------------------------------
Some pseudocode for using this library as a 'sorted list' is:

gdlll_add_element_sorted_ascending(...);
or,
gdlll_add_element_sorted_descending(...);
...
...
elem = gdlll_get_front_element(...);
or,
elem = gdlll_get_last_element(...);
or,
elem = gdlll_get_matching_element(...);
----------------------------------------


----------------------------------------
Some pseudocode for using this library as a 'set' is:


if (gdlll_find_matching_element(...) == NULL) {
    gdlll_add_element_sorted_ascending(...);
    or,
    gdlll_add_element_sorted_descending(...);
}
----------------------------------------


----------------------------------------
Some pseudocode for using this library as an 'unordered_set' is:


if (gdlll_find_matching_element(...) == NULL) {
    gdlll_add_element_to_front(...);
    or,
    gdlll_add_element_to_back(...);
}
----------------------------------------


----------------------------------------
Some pseudocode for using this library as a 'map' is:

For using this library as a 'map', etc, your 'data_ptr' must point to a
structure that has a 'key' member and a 'value' member.

struct mymap
{
    char *key;
    int value;
};

struct mymap *mm;
mm = malloc(sizeof(*mm));
mm->key = malloc(10);
strncpy(mm->key, "abcd", 10);
mm->key[4] = 0;
mm->value = 20;

dup_elem = gdlll_find_matching_element(gdllc_ptr, mm, sizeof(*mm),
                                       compare_elems);
if (dup_elem == NULL) {
    gdlll_add_element_sorted_ascending(gdllc_ptr, mm, sizeof(*mm),
                                       compare_elems);
} else { // if you want to replace exisiting value of the key
    gdlll_replace_data_in_matching_element(gdllc_ptr, dup_elem->data_ptr,
                               sizeof (*(struct mymap *)(dup_elem->data_ptr)),
                               mm, sizeof(*mm), compare_elems);
}
...
...
elem = gdlll_get_front_element(...);
or,
elem = gdlll_get_last_element(...);
or,
elem = gdlll_get_matching_element(...);
----------------------------------------


----------------------------------------
The first element of the doubly linked list can be accessed as (without removing
it from the list): gdllc_ptr->first.
----------------------------------------


----------------------------------------
The last element of the doubly linked list can be accessed as (without removing
it from the list): gdllc_ptr->last.
----------------------------------------


----------------------------------------
If you want to loop through the doubly linked list from the first element to the
last element without removing the elements from the list, then you can use the
following pseudocode:

    for (elem = gdllc_ptr->first; elem != NULL; elem=elem->next) {
        ..do_something..;
    }
----------------------------------------


----------------------------------------
If you want to loop through the doubly linked list from the last element to the
first element without removing the elements from the list, then you can use the
following pseudocode:

    for (elem = gdllc_ptr->last; elem != NULL; elem=elem->prev) {
        ..do_something..;
    }
----------------------------------------

---- End of ReadMe ----

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242938;
	b=XQw75vvL5R6YWK3ZXMnERwaIwAzds9CsGLtx9Kts/7nmchh/dhZeI4mf+gwMuJZOOeRv
	 GVSbhMyi2pgnAPSrJzveNOhfnKHEDNksIZ4e19Gi/ZRxu+KknolLMrvjPYSybX6o5ZmxL
	 y8DWyj8fIN7f3Y0jOlMQ8nab9tOMSqrwAVpgVi0UF7qQoaapZudhDYDYiNmQ/aK8rbJ0u
	 fAvZqdRFsW86A8RS6uuZRid+TZSBg91IMUXNg27G70YdXe15IXNfbbd9y4tuslafDtMby
	 lTJPXaFzjOq5zVhfBw1wvjezF6hNBc10708WZaauomWGz0IO+xEtnbqj7/9bweU2lfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CopzMn3/nFerBnE/GdblZ7zK5v1ArYsfJb6wtirCbOY=;
	b=11rwsfg43MiFesHN2EXT0sGtBjrgkXFtNSSBqhS9U8SH+7hzvpjqRlFa14OR5rbTEP1m
	 BqPq9JK6EfPRHwuP9T9STFaercEThz2L5wiFft5vxklUaPcZEvhB3YZG1PHqoI7K03SKc
	 uMpAbAWWF6CMPHgw7//cYw2M00tm/Jl63uHFtPso9l65rn/rfCaWZRsSMa6rxtAh8yThK
	 8ylmDlM+LiBYMp7FpYVOY69d1bdodCdLdlO59N9O6n3YxyKv+yBcDfuqGW3KqZCExd6Pm
	 TWnml99SjIuCKCQ96aoxn3ofTyDbkxFS0HzKiwUZPZm8LhMGtWABZGm55hZKVYIRH7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moVCDirF;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97918606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:08:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97918606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moVCDirF
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1755240f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:08:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797242936; x=1797847736; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CopzMn3/nFerBnE/GdblZ7zK5v1ArYsfJb6wtirCbOY=;
        b=moVCDirFx/md1t6KbWiTlVfMAv1+qxHoQRswN3s7Yze4p1J99UWYw5UrYsTdopbER6
         VCA3u5UQnoqPT5JgbYHqv6UbYKYEe1CmKQ6EUqCtI1EN8e/nYno9RndJp32ZTRKQm8AZ
         nrP+UKLqctVeEMhn5g0K1/QxCtidKZ0UpPa3782ni1d3/qx5C4jA9+HQ0VHqpycyATR2
         AOQbcryyRP+2t8x+cu5ruagGCq9vLU3CEaF0Y8/zzutCv0VLDHlG/vYbg0YVj4USOmKq
         /EsAZFM1qtI/9qPHhgoM5HVlVVmyGks5J3n+ou0O6PPMi8V6bc1udYgDYGBO36pW23sa
         MBHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242936; x=1797847736;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CopzMn3/nFerBnE/GdblZ7zK5v1ArYsfJb6wtirCbOY=;
        b=waRQXKdHCZaCzaNvScOTD344NQ4oUfq7NFYuZyngWYlCynEBfiQSp5TzG2t6ldN13c
         gJ8eWmJSzeNksopFkLsGzXHorcx6NVzwJz0v5IhA3R76ahPTV/w9Lfd+fn4ifC3BOW0D
         8ux3CkUizEjJUa/xFFg1XhrURng8r+1kP3asPDHbBAAPA/ugL2f0Surh/Ck5QSEVlYd8
         RzSq5XCT4pNrj5VZ+nKJJfiz3bBk2MUtLe7bWhZco5fq7OkhADv5f3SfPKnxykZKIXZ9
         Iv9jCoVAMz5XtI2R5XAlQ0a0LDSP22l9k7Xi4SxdOjpfOEwhubWZn1njFLtNpIZ7Pg20
         cqqA==
X-Forwarded-Encrypted: i=1; AL+hErFDaK7Bsi+LhgqBwhGCGKfqTMxsKSGTe/WmYhh2TLFhAq5KSOg+Jo4s/duc68XtvAYMzN82pHJr/UD088M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKv3akjdQ04/Enb2xz6lfRArXshnri40VWeBGvO7H0HH1wkOzr
	MJxAglK1FovVlwN97umsC5fDvtb4ON5q5yEpdpTSTS3Gu62bPjsgCpu6
X-Gm-Gg: AZFdTZfSMRoQSHGODwo5fW7nY7mOxtqb/xzb6rksuocxc6utff83dysMiz/3WWlGwqX
	68SaBGShTH+3wzlqauGOQaniftAF84tUn74JB6dnFplUxAMMRolOQ6OdzvExbjNzo2DZp6yScBm
	hSMm0oviJxP4Gj1+9rSPtQjmp2L1qX+wTFFPRNYfByOsmCmWwKFeGGnYrX2s6Zw+R+e5x0MB4Q/
	IoqFt4x4ygw52ZCwtxX6tUqCDCKfwgt8iOlfN1nbFOUTLWwycXf2Ce+f9J083jvftvKZkdJAHJk
	Hd/K9N3mnUrqhzvk8PDK03kO/BIT1d9drlWqjnF5yiHmNNV7EXiY1UFv9UgWTA+RccI4O0FDeoN
	eWzEJcOvgdQDH/O/NaG0+X++6OjXIrZlwc2Xc2hMiQiWK6Al30ZKPOH3UR+8o53ceI8sfMnOKnh
	t8ynvQi2MbiiT4ER7vu2VOkuB9tmVMYQNaSYEpRGgKVf5DqoglAhW1JWSfzUZ1ATVyAPlXRbwqF
	gkvEvTLzvHLQ2ucpQRlBVWDNEDzKU6P6ooigiDuAKbngOIYztLOOI2slt3Ua3IQRUQXjisBIOwp
	ybNHBJKIXHf7DtMfaAsIvrj20yWTVv3ktUAfI6TPLP8x7aWDYZwv3yZc
X-Received: by 2002:a05:6000:2585:b0:4b9:15d1:46c9 with SMTP id ffacd0b85a97d-4e4e3405bf8mr10826376f8f.5.1797242935694;
        Mon, 14 Dec 2026 02:08:55 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c20941asm9142629f8f.12.2026.12.14.02.08.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:08:55 -0800 (PST)
Message-ID: <d3326f16-8703-496b-bd98-30c30bc28ed4@gmail.com>
Date: Mon, 14 Dec 2026 11:08:53 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 21/21] selftests/mm: add shared unreserved allocation
 rollback HugeTLB test
To: ackerleytng@google.com, Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Shuah Khan <shuah@kernel.org>, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, Aveline Noir <jm5905938@gmail.com>,
 Chris Mason <mason@kernel.org>, David Carlier <devnexen@gmail.com>,
 Gregory Price <gourry@gourry.net>, Hanxiang Xu <xuhx@hust.edu.cn>,
 Hongfu Li <lihongfu@kylinos.cn>, Jianyue Wu <wujianyue000@gmail.com>,
 Jinmeng Zhou <zhoujinmeng@bytedance.com>, Josef Bacik
 <josef@toxicpanda.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Kaitao Cheng <kaitao.cheng@linux.dev>,
 Karl Mehltretter <kmehltretter@gmail.com>, Lance Yang
 <lance.yang@linux.dev>, Lisa Wang <wyihan@google.com>,
 Usama Arif <usama.arif@linux.dev>, Wupeng Ma <mawupeng1@huawei.com>,
 Zhao Li <enderaoelyther@gmail.com>
References: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
 <20261213-hugetlb-accounting-v1-21-643564f4f9c6@google.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261213-hugetlb-accounting-v1-21-643564f4f9c6@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 3:56 AM, Ackerley Tng via B4 Relay wrote:
> From: Ackerley Tng <ackerleytng@google.com>
> 
> When an unreserved shared mapping allocates a hugepage using a subpool
> minimum reservation and then fails before instantiating the page, the
> error path removes the reservation map entry while leaving the
> restore-reserve flag set on the folio. Freeing the folio then
> increments the global reservation count without returning the page to
> the subpool, draining subpool minimum reserves and leaking subpool
> usage and global reservations that survive unmount.

if I'm not wrong, with the flag set the entry stays in the reserve map,
and truncation gives it back to the subpool, so nothing survives unmount.

[snip]

> +	nr_rollbacks = variant->min_hpages > 0 ? variant->min_hpages : 1;
> +	for (i = 0; i < nr_rollbacks; i++) {
> +		uffd_copy.dst = (unsigned long)addr;

all the copies hit the same index, so the floor never drains and
min_only passes even without David's fix.

maybe use a different index each time, min_hpages + 1 of them?

-- 
cheers,
jose a. p-a

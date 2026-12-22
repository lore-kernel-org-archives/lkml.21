Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935913;
	b=LLn6uWgsnQI1hkQxSzQmVnkK+2KB2wPxzPdmv4pShXKW0WJzmdC8GbWYBRqkFvLKX/K8
	 nVnoQCM96QwUucGssjSvhFdLvKVDa/kSRGJpvvseSrULkAUihILEPfUoi2OsClSzgdMYs
	 QH8RqYFAUSGbxSEGaaapZUgp7zmeDaqsU4vOxLOC7ndG7v3mg0UIXY4lGdFjezQx9sNhB
	 rpGgRt6ZjW/jsN6diL6Zjvi2/KiF5AwCg6kA/pjIosSu5QJKu7Z1StDhXCv8el7AQzoiV
	 TIbS9bQW+1kXLZr+A3JI8ieTsnd1Q4pJEP+migTgdhZxd7/WrMazeXzAEtyUpzhwBZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FagGmcV7+niWTJMFMfU5frOapBzpjfywUvbA1EwPYxM=;
	b=n7MbXlEs0fj4tmU3P338YlSaLkyXdgxabE31TivSF7KQ6zzYHgE/SmEpE/tqhWrXOQc7
	 3LFhWzE+Jw8DlFUF2EBk1TeLrCTLLOGdzOk6S9qyLIxrNUQUstXIS0iq7CYOVl5FamPhk
	 f5C2bsmOYk4sNAFLUnuI43FBjkqgRM/Sacclp4fA/ZyWHBcA1O+TKMrLJT/AkQguMkBFf
	 edC5ZJDiWo0QAU8CzEh/XY9p/qohkEIII5lE9dir2dxwCQe/68c3ErkhH3GuIXYdw/Bpl
	 0oCzwOZ8GDgbh9YI4H5u6UKOYQeSeGXfmK0qxc/m1e6kzcaXoBl4xMGbKfmwyKyGDXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dCuBNnYh;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EB80606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EB80606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dCuBNnYh
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so365677f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:38:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797935911; x=1798540711; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FagGmcV7+niWTJMFMfU5frOapBzpjfywUvbA1EwPYxM=;
        b=dCuBNnYhW5SMpOI9HYxnDccxFlUjMs9dkfik/OdnMjE0cR24xkGZ0DcBF2+2I/EM2v
         IRlpIHue6Dopfla0zT/chA76F4ULgMXKYIWGEd+Tr37nsTqZO/FIG1YMBvSld50KlMq4
         00Ne7W2tmtq/AjlLwp+ETHIch+Z3fODKVy9ZshYVkrjeZmSC6CuenOHhoJAlxcE88u37
         ojPQqpEYKxhuJKVv3eMzkMqD0UlUGbXEw2y1P1SmaUZNuw8CzOWNuTRAJVwhk/6gxn+1
         hSjd3K5j2hrDBGVIIbipfG/zfLgkM23mWQbDKTkCjclp0PCz5/FZcYcdhR9OFn5gLEX5
         l71A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935911; x=1798540711;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FagGmcV7+niWTJMFMfU5frOapBzpjfywUvbA1EwPYxM=;
        b=Rcb1u5RdByC9h8V3KLeZhMC/SYPQPpMfAoqRNjCavBjVm9rVvsJdXYZZHAbscCNJu3
         ewNjqn/QEM1sIOv93jeU8aNp21Hxve4zNTpBQxf+wG7LKylBHxTGUdpcZdzQdoqzdos2
         XtW5QbHRqtBYfRGgAOpXWk/Yzfd0cgePUTlSTQmWkKWuDJj8KQyv+PTGzyt8MMVe49gt
         YNakkgoM6mpmOprpgkvg0H6z7qlmWUkRe6s1O0Ma+yY49OgQFefQhMXkUVSd/cDEhjbb
         jMqN80fAcgOkbhRYzLkX6aLKFFhbWrdI4DdXvEQpRJez2pSR9NphkxtqJ5FCulQajH9O
         g+MQ==
X-Forwarded-Encrypted: i=1; AL+hErFuRhCbeUZn6rWxoAeEV0E87Vg89+gBLc2qVNzWh71X8SPuKinVrcO5HsEq5h0goCerEkj3jF9IawMmDmY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLkhVaMsyXnhRsMF1/AK5Oa02Cx3Ef64v7h8mFbSer5iIYbYD5
	RPabKddPgj1hNqg/Mo81VCOsu2ykECFHYDjDou8EPQ//skDdIYy59hSltH0q9VUH9eE=
X-Gm-Gg: AZFdTZdE6eWuhEPNJbUZ38o6x6e3pg2f+b3TR6Zw6u/qPETjeAPS6/h0WQ8VRZt9U51
	J637bMmLHCTIY7ftVbA8QLdEDWYehIhRMjjObo7UcT5NK1FvQJKEoCUDdsDAF2HfNIT/gq3Zwf/
	X52E6YBuKEX74lThPTSpAr4fpnWCkP+N8ePXIMODc/BaRGk2HbvwaAOs8xvpbj3CpmCrvbRFsLs
	2Na5LZc96KD0CS468LsnR+8254r/gZ7535urO5PoVH/IqMlvdilGQxTp/XipYxMN5tbZuZ0dAAN
	I5i4SN/L8JGkYhUIgru7ok5JmuAfIhVJLcIqdSUhgnN/eNtHZaVprTAfEJlw5T92QQ6RFNFdaib
	pTzxoV/ZW2DOM6/jteSvDUzFFpnTeXph4q8XqV8wiTptb9yXe53+a0/PJQB/iEc+aLEWyAGH/Ij
	pJintAmz3a+IQdGYOqNX6B+0GhUuD4l2S+7Cr5CtlbT8+lbpySkUXyom/xYdWipGvd5bxh6nCiH
	QWB3YwnflpmmFcVfcxjozDInAoXbfT/DPgq/49A1/EuTKIuL0c4XXlU1NLv9+BG94Cpz6xwQ9Ip
	hOxhCcW65gSiUW4K3DPU6hYxBMc3cEtJTFJkSgqdhWK9wSRa7MlfWIBH8Hh30Auy7SvZDCvE2vY
	qsiVlkQe51nQ=
X-Received: by 2002:a05:600c:800e:b0:4bc:3ac9:31f1 with SMTP id 5b1f17b1804b1-4bdcf8ecfb2mr26213845e9.33.1797935911469;
        Tue, 22 Dec 2026 02:38:31 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcec99e9asm38861225e9.10.2026.12.22.02.38.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 02:38:31 -0800 (PST)
Message-ID: <7bc2a8c5-9dc8-464e-8e59-1d83986cd67e@suse.com>
Date: Tue, 22 Dec 2026 11:38:30 +0100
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
Subject: Re: [PATCH v2] lib/test_kmod: avoid calling kthread_stop() under
 thread_mutex
To: Keqin Zhang <2024302183046@whu.edu.cn>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>,
 linux-kernel@vger.kernel.org, linux-modules@vger.kernel.org
References: <179786275472.243262.15567369516526165570@whu.edu.cn>
 <179792231620.288180.6804066420542818467@whu.edu.cn>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <179792231620.288180.6804066420542818467@whu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/22/26 7:51 AM, Keqin Zhang wrote:
> test_dev_kmod_stop_tests() acquires test_dev->thread_mutex and calls
> kthread_stop(info->task_sync) while still holding it.  However, the
> worker thread run_request() acquires test_dev->thread_mutex before
> clearing info->task_sync and returning.  If test_dev_kmod_stop_tests()
> enters kthread_stop() while run_request() is waiting on thread_mutex
> (or before run_request() reaches it), both contexts deadlock.
> 
> Take a reference on task_sync with get_task_struct() while holding
> thread_mutex, drop thread_mutex across kthread_stop_put(), and then
> re-acquire thread_mutex before clearing info->task_sync.  Holding the
> task_struct reference prevents use-after-free if run_request() exits
> before kthread_stop_put() completes, while both callers of
> test_dev_kmod_stop_tests() already hold trigger_mutex and config_mutex
> so test_dev->info and config->num_threads cannot change.

A fix for this issue was posted earlier and should land in mainline
soon:

https://lore.kernel.org/linux-modules/20261206015533.3417145-1-202300460064@mail.sdu.edu.cn/

-- 
Thanks,
Petr

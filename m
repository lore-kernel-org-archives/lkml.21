Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722880;
	b=hB6fYhp80PLvkbuqKECaoowx13ew2I4eqCxcKJ+XDye03z/oXwbEQg+P3KRIljsen7bu
	 JRern9GRCVoy+69mfiTlqWrsY8pb2hDHq1g+CZ5K0X5cpin+NBTn9JXWif+j3PAutMggP
	 kNSbRptInOdOq10c6+PqmkocA1MDYx2Tm8JvLCs/GrCHpL2lYDv5W9yajgcyBoTW94VLg
	 QH/V4K9VFptvWK01m7ivlDoCPnsO+tWVrbBS6DdyXBSTX/7aZ7fRF/RoQU2gK92hIB4bL
	 sD+p81Rnx1GCMjT76H9IHDTEvH69Ll5uwkZfkuY8EbkJP+mvG9GG5zO4BigM8ob/EnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=b1jpha94r4LwBvQ9E1jyrLRvB6KmZFhxf45ZAOdJBUA=;
	b=ZDu4DsFLWLXGJZJgP/aZNUrhMckldab8/KzYMUm+rcw3xvtUulLBb1joa4xALh3b0OrN
	 FpYLChPRwXtZTkQRLKdMDNkwIar3RdgKbzEud3seEL1O513GRcM7Luu9R7/pXDGHRzmbc
	 /5Kkl88c68BfJ3NFrhytk6RrhgKTcFBXNBTd4YPWAmad4r71+bJFEp148SGu9Z+dFdR7S
	 PH1azBk1+neoWNmd2aG1uxDXHJIJOjQegynfQljgs+4qCI3s65+k2bcLTUrPM8Zu2l5K1
	 GeYw/yzfVSSGDssfB95lntHJUMvTx1xIHz/D6s8g/muzA8+GTzT0lg1xKIjeZN5FyNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=IkGh+aEw;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B42606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15B42606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=IkGh+aEw
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so3505276f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 01:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796722878; x=1797327678; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b1jpha94r4LwBvQ9E1jyrLRvB6KmZFhxf45ZAOdJBUA=;
        b=IkGh+aEwUkes9ow0MzIUsC6sipanRaa364l4sgd+1bYUkFKyctv2YCpbqWqbbMysbr
         RDpWTVlAd9vJSuoIlwiiC2xbBoCjtkaY+Vr6jtkh5ewW41EgPRh96nuUeOkOWlNCuXeq
         OWRHn1qRnfWaIJrvPPGop579L7xdpEeX32cxttJL44MWIKZ9MQu14pJt5Y9hgBOjRsHr
         ZUC3r2e3x3V3P6n6tJUbow05mfMx96sPa6pSTm2yblF/zy5KhEQlzucNhZM7GNjY1qyT
         f9+WeVJzuSCe3acPiqstEMOTOnYPqI51JUDgWV2/T3s41uX8k8IcyKVvqIzvPXSYu3QW
         s3pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796722878; x=1797327678;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b1jpha94r4LwBvQ9E1jyrLRvB6KmZFhxf45ZAOdJBUA=;
        b=vxUE1zJgWQhlZgopzWTasGE9FbvsrB2T0fHnFKhBEZ9pEsu9y+zpduAKL8Bdd7BV2G
         tZ2FYh/OQByWVQCap5ciCIE1/WvGN2zpdfFMNt9cH6FkuVzy4/q2fM2FrKanoazFp/Sa
         D7mLJ5fxwKSmunvVq25GmZFXPwnXiZYZVDjUUt1EUx5zMifpg3vu3MTVt1nROcXrI6gU
         vWO707Ke56zHSYr1er5/8Qv18PAIfslL7cCOpgYbN9Uh8vzyd/yp+sau3oZFzrpBD4U6
         K1KayDaEcDlhf2S3ddB9SxBi+0RNp4NeWjRpCITNuBQhjLvKVePo8j5WKbCPuPapsxdA
         QpTQ==
X-Forwarded-Encrypted: i=1; AL+hErH0GQRL3rv0L/9EAex9IGY5pwOgksipIRHTam/jin9e/5/2ln2+ijjeoloUPeBglpxnCcSw15YzLnU3WxY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9B8hQWgU/Qzk3XvGa2burfMgB6K765qi8Kqrroiw2bTdkZBxfJ
	I86OgBdT65ySlcgk5MtKQETvK0HBB6fsXeA8AxSuOo4Ojzi5aqJM02MwDme+09zw9xGJx2yF9OM
	uL4gQGZw=
X-Gm-Gg: AZFdTZdoptNC+f43Pr3YOU/o6jFlu2W1bXuz4N0S8Yu+Vznk4s5cG2WbV0w2AA63tfS
	/Ipf1nsNONx9eaW2WWzOkqPNquXMO053we/bBNwD4cDYJSl2Dc4AZlnT4BER4s7APSvkPsgjY6W
	EqYUWXKmwmNWfVc0VGf6k/twE33vuGmz7AuikbuqZRB13XQ/djV8UKZc0bzjfRibrf80Os+IYEo
	sq4r+Rb/9q0r4b52nunBUXtZxAf+cFUMGfjhkJMpjh5IlbtuxNPuR8ireHinFurtAqQGkd4F9oB
	WlAVZRNeG9oFo7rBSlsl6CKxUec36VPMC9s9yUCgLOc6c88pHlXl1l4DJtRk4C29rqu37yrhxQ1
	9B2CkKMSNpPMTVO9q6ZYY6k4dk9ngdsvGnISNX3R6jkdJbgczZa2V5jIbhTgLBq1eV0zZyixoa5
	Ak8V6zq46gsoqRb2c3awddpP3i9i5lCD88bKDXHaVUBAXqqDB1VhLK9CGvZqBxvJZtlZR1hBwPo
	3OaXhiZb0gufwxKa0P77ugKFOvoEGdunpoiu5XaUL3JHXXEZLliqWIJbIaqKwD14i5dxRWsxzG2
	vYjq/J47GweyPWhYx3ZAU+kgXkMOMAX3N/OxRsOeLK4qB1QBMsbyI2Fg5Py0YDAksvlT6oQ7dhh
	BDKSOMQhAVw==
X-Received: by 2002:a05:600c:470a:b0:4bb:aa4f:c027 with SMTP id 5b1f17b1804b1-4bbeb603179mr280417935e9.0.1796722878451;
        Tue, 08 Dec 2026 01:41:18 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bd2e70sm57932095e9.8.2026.12.08.01.41.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 01:41:18 -0800 (PST)
Message-ID: <b3c269a8-2e9e-4516-b5a9-9641e2faa091@suse.com>
Date: Tue, 8 Dec 2026 10:41:17 +0100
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
Subject: Re: [PATCH] test_kmod: Stop worker threads outside thread_mutex
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: mcgrof@kernel.org, da.gomez@kernel.org, samitolvanen@google.com,
 atomlin@atomlin.com, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261206015533.3417145-1-202300460064@mail.sdu.edu.cn>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261206015533.3417145-1-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/6/26 2:55 AM, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> 
> test_dev_kmod_stop_tests() holds thread_mutex while kthread_stop()
> waits for a worker to exit. The worker needs that same mutex to
> clear its task slot and record completion, so cleanup can deadlock.
> 
> Take a reference to the task under thread_mutex, release the mutex
> while stopping the task, then clear the slot under the mutex. This
> also clears the slot when the worker is stopped before its thread
> function runs.
> 
> Release the filesystem module reference in the worker that acquires
> it and retain only the lookup result in the slot. Reusing a slot
> then leaves the stop path with no filesystem reference to release.
> 
> Fixes: d9c6a72d6fa2 ("kmod: add test driver to stress test the module loader")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Looks ok to me.

Reviewed-by: Petr Pavlu <petr.pavlu@suse.com>

> @@ -346,33 +317,31 @@ static int try_one_request(struct kmod_test_device *test_dev, unsigned int idx)
>  	return fail_ret;
>  }
>  
> +/* Both callers hold trigger_mutex and config_mutex. */
>  static void test_dev_kmod_stop_tests(struct kmod_test_device *test_dev)

Nit: This comment-only note is consistent with the rest of the
lib/test_kmod.c code. In the future, the module could instead use sparse
annotations or lockdep assertions to describe its locking. Here, that
would look something like this:

static void test_dev_kmod_stop_tests(struct kmod_test_device *test_dev)
    __must_hold(&test_dev->trigger_mutex, &test_dev->config_mutex)

-- 
Thanks,
Petr

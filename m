Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798592261;
	b=lh1kcjDTM/MSuM5eaUW+sw9mA/AClm7bd0ab0n3aFVPEPV5qheqrvNboHS4mi+r3hZKP
	 xLZ45LhxEBuILuu3VLz/TqeLJJD2NccDxVRBw/4T+q7e5qqoKMEHowe6eOwknsHis+T0T
	 iROgnAuVTGfNVT7jq3ceEjt+kmRVtspi4m+mFQjyq8p0eYdULUJpKJ6QkGeO7e4+D4FS8
	 YaEO11oym+vcCV080tSBUL0cXHe2PTB6OyOf3YRp3PdC/UxoeWKDXwzByfagSKLTuy8MZ
	 8iBLKMzgRtZNLL08oBysJYnOE401VswKFVYJMG4Ao4KjIVAlSGCaYkdpFzCB2Tq2FfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798592261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=T2rKhiKhBvu0B5CSAjY2+gk30vATqAgmKWCdAEylOF0=;
	b=flwFpfarGWz/XgSa1xFF4+XVPUxwaCOsOl0CKUm8CB/dKOwu2iuwhYyOu8JQ2ZeXUjge
	 YUXequ3+VIqjL3AqRtT86kgUUHFFvegisaJiTLcDMJzT4Bv9KanoNOUk3I+mdjonX7Xiw
	 4EUK6Og8368DVPrPYUGKw9USUww4PnfEkNRa/cueaVWkHeCASMpXv8l+iXyvk7hKW58l2
	 YWA7tUT27FdZsRCrLVdwkjbhv3MN71mdUtUi4moMjTILC8GSJW1txDs1inYU7MSA0NWF9
	 3t6Ko58TTOHf+IrTP3zmOcoKXZSyiQuQetQE1YlC9ju77hRxuasu5X4azLMOTxs9qog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fUAxAQIr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D5DE606A688
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:57:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D5DE606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fUAxAQIr
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-588b90147f1so3656973b6e.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:57:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798592260; cv=none;
        d=google.com; s=arc-20260327;
        b=JN6ploFqEqq0/Allf9jaFRVrnnN+LFYtBn8tfXL7sjTimuAYgoTeVaPOLWbeNox2ev
         YEK9zUtE6tvvA33mAQFjD4QkLNdJDOd8JmdI51BvJaLU9ECOe3FV8HnrEVSGDOnRJ+uO
         WpjOxPEd5hkhFuCkaqNWUro1XF5pdEeMSYp9mK51mif9npOLNLFahea6KboMcHh8yIqQ
         MrDiKnf6ZTkE7UgN8uDHmiEWB7BPnrFeXStQBW209s57ohbjbLv2lyNc4+g8CYsVrEk8
         VIJLGRLtqPbaqKd+zW7h4qXNtCjj+l9E87li9ohiD5XHlmGVVbSO238ZdMWFcvd0Fd5W
         8z/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=T2rKhiKhBvu0B5CSAjY2+gk30vATqAgmKWCdAEylOF0=;
        fh=QdvXMBnW4KkyAShNWWDr9x2epkdVt2YMLTcB+gjgAqg=;
        b=dAcGJ33BT2n8yC7RlmA35dTXjN3ss+RPorJq89ZiBgUehbeaJ861gJChKx9JUA2d40
         2xsOO+XHaj20U3EvfDT4skTyigwDIRR0I0bwsvXkUi6ZQxiNc4Q31hhJRaXKmQXr+aON
         aO5R8MEbE+RH1KTHoN0zRv9ADAEJJIQnEPK6OYaPbvTh4zbqMMl6AIOhu9uJyVJ3NN2O
         dN2ag+HRYfOw8dbmSvjo9wINPGX4PVJVWqvKDbweEZ4b1foFRHs6zEZoLtGCy+C+UjHx
         E5zpVbkWAB10oYvCOlVtmCHEShnoWz1V7eJ1ZbUG6MvSnFJ3IoNM8uOR6+rfPCn2hJSU
         oHiw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798592260; x=1799197060; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T2rKhiKhBvu0B5CSAjY2+gk30vATqAgmKWCdAEylOF0=;
        b=fUAxAQIr5kSBHGUJgnUvsujoNXUfnzoh8yHkykhURY7w2cyTfuNiTrR6cW+lg5yv/7
         Q2jGvAIGPiiXCPJVINocq7hW/o2Wzny+ENAHICmM47K93ypuaPGWlVF9klGC6ruYp3QF
         /89XnH6zI7fqEIL60akPddj0oBLbpWv0YJPV3T5el+9dFH6ccIkCOea1xVbdIqAPaKtx
         0bdcjTdVrF5p3snBsurlfYyqc7z80RiCBMXscKYtLAlc3GvmV+vRI0d90/yfHigYQZRb
         8/JiOSKrquD4TRb4iwN1EBXzWl6CRpDkiFxbFWHc5ZEWZ5pYd24FAs6XIuGzEW4fdehd
         xnHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798592260; x=1799197060;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=T2rKhiKhBvu0B5CSAjY2+gk30vATqAgmKWCdAEylOF0=;
        b=ZA4/FnHPM9IdjzS5Kd1yLn8XtpOUPcauiKojeiNWLjkOhYE01XOdSA1XyiPPlF+sG+
         41bWK+vqSGxEPZr09BKxdDRzR1BgymdTeJz5vhc0UmlA8IeAcFjpprowzzckxaEyC8fp
         5XYEq+23b2/sBOQ0XQxsTBJzC3F4TjbaqE1TlJzr0IcrgDRuGgeyqB7k/INhe6esrIHZ
         GR1UbgOwzFvreI9jZLFJOemG4IiD9BsR9gAWNFVyQVuEHg+oGYmc/7B3RpP62EkyXEwP
         lLub7N7jIwNfohLMnhW4jXgh4tvGD/SRS0bT+QCPtkF1vlQLiRhPH10V69O+/IJF+IUR
         NK2w==
X-Forwarded-Encrypted: i=1; AL+hErF7stZ53vaaFiONKvyO6xXy+NhG79sqquw4gNR20o6SyBbaJhOnm2BZl5r4UFg/9PCxhuEolx2ipoihywc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGH2BAONikb8SXqpBsHIci7Ufj/jhM1c+e2OIHSKCLc8/wPuUp4
	ywOOaxxv6qz4RnzfE+NvWvyvQCakrF/62Xh+GYupbe4UjSKnG1HOc8Io2XSYhC8xiH6u88zU4tI
	9XkG1gmHqA2tbc68StbXLYTEfNVj+qxk=
X-Gm-Gg: AZFdTZcRXfZ1zx45StWL7iqlBVV2eGlZWHMZHSgRaUweHSAxtrDj5phlfdSHpddWwEH
	JOl0hel/GEsCVIXBQCL563xNLTTnmwdMVXFlxY/DoykIVr1wqo/XYQy1zQ68f7hfMIUViurbGR9
	IA2yDyzHEY+z4Y3Z7xCyh4tY8UK0i/vFEWX2Tos3CRzb7ZgbXJLAZxTgr7zy9zkyMvvus5GU5vK
	u+9C7oatQDagxUDeZ2GxX2PAYdhms7ScjnEwnxAnxaC1NhSxmtao7idxlkGLAKnZfVwG7O61+Fu
	xK9y+AslZ/uDmnUP+VAU1prK/DFZ7QA/4JTEJL5W0WeE1wXQXqno4n3rIbd79oHwxV9+Vu9K0yr
	f/pIH6xACTDg9lVU4PuxMZFu58fFCvGtZXmuVdRj/DwAVGxL/0sQFkaEmG9Tf75kSW0/z572qsv
	C9uNQrAdvJWxZnpEiwtmw6gVeaTIcqTY7ACdH1DpRroWqw
X-Received: by 2002:a05:6808:2205:b0:587:8ac9:675e with SMTP id
 5614622812f47-589a3ea3300mr19093230b6e.23.1798592260131; Tue, 29 Dec 2026
 16:57:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229154955.141199-2-moha.bekh.pro@gmail.com> <5a1a937245dd036e9d9fc51242fef9349b2be1dd9c8602f36faa9593bb1c5d28@mail.kernel.org>
In-Reply-To: <5a1a937245dd036e9d9fc51242fef9349b2be1dd9c8602f36faa9593bb1c5d28@mail.kernel.org>
From: Mohamed Bekheira <moha.bekh.pro@gmail.com>
Date: Wed, 30 Dec 2026 01:57:29 +0100
X-Gm-Features: Aa3M54qU7ZCe6phZU1cG7Lcv8WpRCkMTo9lDJGVWvKwyED_vcQVOosHWJk9NFKM
Message-ID: <CA+TGQ+p-9ZkCNgXCCCaf4+6_Q17KMtSTCfFGNJDSX_p4rU2o_Q@mail.gmail.com>
Subject: Re: [PATCH 1/1] mm: memcg: do not drop stock references from kmalloc_nolock()
To: bot+bpf-ci@kernel.org
Cc: hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev, 
	shakeel.butt@linux.dev, akpm@linux-foundation.org, muchun.song@linux.dev, 
	vbabka@kernel.org, harry@kernel.org, hao.li@linux.dev, ast@kernel.org, 
	tj@kernel.org, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	bpf@vger.kernel.org, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org, 
	andrii@kernel.org, daniel@iogearbox.net, martin.lau@kernel.org, 
	eddyz87@gmail.com, yonghong.song@linux.dev, mason@kernel.org, 
	ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 30, 2026, bot+bpf-ci@kernel.org wrote:
> Possible remaining css_put()/wakeup under runqueue lock via
> free_pages_nolock(), since page uncharge hardcodes true

Right, v1 did not cover that path. v2 takes the approach Roman
suggested instead and defers the css_release() work to irq_work, so a
last css_put() from free_pages_nolock() is covered as well:

https://lore.kernel.org/all/20261229214205.389094-1-moha.bekh.pro@gmail.com/

> Would deferring the css_release() work to irq_work, as obj_cgroup_release()
> does, be preferable to plumbing allow_spinning through the uncharge and
> stock paths?

Yes, that is what v2 does; v1 is superseded.

Thanks,
Mohamed

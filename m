Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796943667;
	b=nt5o2T9NnPM9NWKb1uKYRSMJ7Rzte2USqGnSEKZ5pFKoA5gtNVyG/OterM18m/QPTyud
	 pJJBMGG3XgHra96JjP3IFxXamjGVmUx3yRma81kAkY4EwSyNCG+GC2YB1tjYjzi2viXHH
	 ZgrHPXgeylU7fh2tTrQSOes3kPiwyd9eMGQ9LLyNS0I79qjUlzDotJP1Y8HOBXBpZt4N/
	 hlNXMTWS/YVrreF/Ywh/dzaC+WPFNnn36ihMJweK72YJG5ZTrPfZuIqlFvVbjQc8PCcwr
	 PD+5BKkx+CodTCFG/CA/CW14XVEUuSez+v3eqmREyxUbnWMWKkQF/h/AIZH9CwJftFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943667;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=NBn/EbIVLAM1Uj1ocAT9aGk6huLCeTvGR4zNWq+u2fw=;
	b=hkEfE2od9PZHQIWtxckAcY54e1X/Bqpy3skuJPDnsMB1sUwl4Gu275jaGwSUZEO6ISN/
	 jrMbIcQ4xPH1ov571S6EDNCgcOTUytaGc6sxoz5e9vvzkM8ap7ZDhZIwX/mFwaLwA1oY5
	 FsYliCujeVWaRign/UjdRDbl4rCvkeZBKQbgZgsM5cg0Itu70gc/Ee03s17JZoTTRCSZc
	 eFV0/bmGMy/p7g4AeFwffga0oTffJNQ9aTOAYIWZE5l1v3cb/hLmqy/cSpNocRG8DXD2w
	 fVFrySKBNmscIJR4jHWyaHUMx+xG7o0S0GcCLdErWrh/O3acUDbZVLQiV8EEGz0Aw3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gV+dhdiO;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QvofWVZO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B5C1606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:01:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B5C1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gV+dhdiO;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QvofWVZO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796943665;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NBn/EbIVLAM1Uj1ocAT9aGk6huLCeTvGR4zNWq+u2fw=;
	b=gV+dhdiOHNjZpjfDY2EUj5JqR3t66BIRQz/iShmjD+lHA59jWcRNBd2OQXPR/hSDeuRLUw
	x+ET3Hv5ogd12/qCZyOYEsgZg8eDtgajeD6/t8SFrTZKbtd9C0Mv2AkQACDkomREfq945D
	xTN0C44uS1ErEXNwe0FbnG+887qbda4=
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com
 [209.85.221.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-417-BoNuLLuVNf-ATm-Z09VanA-1; Thu, 10 Dec 2026 23:01:03 +0000
X-MC-Unique: BoNuLLuVNf-ATm-Z09VanA-1
X-Mimecast-MFC-AGG-ID: BoNuLLuVNf-ATm-Z09VanA_1796943663
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f046bf6c42so328281e0c.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:01:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796943663; cv=none;
        d=google.com; s=arc-20260327;
        b=evh+7tEk/HSKnSneJg+TWaii3kwIzn4KmmNwL2OYrerqdXQYPUaWTMtsihTdjMcRVU
         dQO1S4w8B1TcBUPygsFTpSiwhBUrlzejkJdpSLQWR3ThQloCI8fHBurqmwdeYoSQVMCX
         2rnHhn+W4m8rHAVei3Ce15CVpAK041gr12n0fOn28ttCvh1QggdN34lSSqIG8PqWIApC
         IsVI+RwwIF4MXPrV6xgZzmXHYmNmGSeck+e+W2I505sChl32Mbv/NYN+MoJQqAVCvUoN
         bh6gJZYGvLMjWfDlMxlZCd0TCXpEMj0SJs0laV245U4TWtt+YRCYEbPfA4Gydxs7ScPK
         oK/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NBn/EbIVLAM1Uj1ocAT9aGk6huLCeTvGR4zNWq+u2fw=;
        fh=PEPG3Sf1llBuf0je4q0zMwrOZifGLnuCEl7tSwCBUa0=;
        b=PupQGKeTDr6pVZzgN8Se7n805VJwdJhgB8S1h6VVaYBJu8887Cnto6dZz/UB27Az4L
         A2ORQz1VQdpOol/gAt5uKT7HOCcZfs1PqcfWHvHZ0oCOPVyO5HxaAn5ZF7XQZlXPjfXe
         9Fq8xD7deqPc2knQOAvsS1FXuxss84oB6DaH6WjDzYqjO5X7EgoXfjl9or4NpDvHMjpF
         xuFrxDEQvhElHMG3Pr1Jk7zRslAOc7qrU84Ecv1shPXrraWK99X5I0SOTEjilhkHS1gr
         2nl56oWKwyczKzZKQEbfQseqF7rMzGbUZe4ANWirDFq6L3UjS61Jk57uRwn4OYj27nj9
         4t7Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796943663; x=1797548463; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NBn/EbIVLAM1Uj1ocAT9aGk6huLCeTvGR4zNWq+u2fw=;
        b=QvofWVZOFYuFBf7OgJLPBByXYG/YCmguwaK655sQklERQPPoIrWaBU1zqMmOy4U0jU
         t69RisXhVgQx4olTmDl2+9atd+imj9pT7VLQylcrskAyVgTBBE28I4UFmq0IUHZO/ZTX
         aarAFjYmbpdhkUL0Kd6Aw0h6rbGKLqK6GrDJYA4LYb7gZb5mNrHNHzYxXyar011rPguc
         nJyF67N4JfXu0OeCMttoY0ZqlUVkXWdFmeQTVwyyWSjsEt9bdlR0aUItl1VGb5t/MiHF
         wJWiJxzj2Uiu9E+3P669N71JGq5xYnqWldbspYDIhPey6vd/ZW79qwrrRawpE+87KOxf
         Bnzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943663; x=1797548463;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NBn/EbIVLAM1Uj1ocAT9aGk6huLCeTvGR4zNWq+u2fw=;
        b=e/B5GqivwkdFR0y+CajYwBi8aTrGLIuTy+Ey4fEzifCM/kKQw0XjXZ0mjaguqo2hdI
         2nPkSW77tb0IO26ZPgZZ7MXcAkg8cFSxiVEgiCP4ii8dYJeqS+eiTQME53nOHixjBHdK
         iyY++DRNXUBcBWS7tl+DmcwxfCC5W16NJLKVkSalPBVrFGifTMjSbLqM2yvybOwK64ub
         Pjw57Fa4B+A528UmQ515VQZWem5SY3XN/s7tzK0lg3ejboMOMl07qpvEVKGjbr2dsdrH
         59QYTpn3AY54rU9Qh7Cja5RxAT+5nfMdu1tucK7QJs1aVUesK13wLBPdPg0xeazGO2Yh
         AVZQ==
X-Forwarded-Encrypted: i=1; AL+hErEFKRVQG6kwIUWB9g8dDMcZ0gV1L5vmqolkgo03K2nqiVtwru2ZAJsLfV3+2BE5EQMYjqnX/QNOEFqJ1F4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDGDPAXBn0RtmVVnPRD0vF5lrvmkbm5wu0nLsgkzyfPaiCe95g
	j8c7uVNDhUnq5bsFM1swYLBuNtiu/FiTYvW804+JSmbJL+bpPV3uIN2Edakt5X2qngJNWWzq/YM
	pNTUL+B3r6iAWBu46ftn6kUlrRrgsm0Q011XOzOAZvnU2lfe1IErPuMiQmKiWjclQ+FdGaRSCad
	mbrzG79EyQyzdkigCsDNRBOOdMuq7Wcl3XR+SUho2o
X-Gm-Gg: AZFdTZfo613XA/wvg0gNnzilZ1RUsPWNp9jsbzrcWmV7ypJo7YPZW7gD2HPsOK5XhFm
	t6BXhbhwrX9YLg0WkEFzaJMFn+S1wAq9l50mF7PFTLt/Jf64X+yeTvkhjTQbWk8FtwpnnYaRj/a
	lpyHqMUkzqIsEsBVP2HDAXj9ttL7J6em4C5rhlIf1FEWCyQVIMuTXJAH6C
X-Received: by 2002:a05:6122:328a:b0:5f0:31ba:8f39 with SMTP id 71dfb90a1353d-5f06764c067mr927227e0c.17.1796943662671;
        Thu, 10 Dec 2026 15:01:02 -0800 (PST)
X-Received: by 2002:a05:6122:328a:b0:5f0:31ba:8f39 with SMTP id
 71dfb90a1353d-5f06764c067mr927189e0c.17.1796943662093; Thu, 10 Dec 2026
 15:01:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <a2d7e7b2-5a4c-48bc-b567-61e3cbd17786@intel.com>
 <20260410092057.GG3126523@noisy.programming.kicks-ass.net>
 <CAE4VaGAZavgRWDf=ukaj_EJvOO52hTpAYKPe1JEtUE3E2q0y0w@mail.gmail.com>
 <13d982ce42116f876f01a77bae7f02d3800f08fc.camel@linux.intel.com>
 <avqYbuJPHo4zLDOd@three-body> <CAE4VaGAL5FPGUrG76pzf=9pJTaMWa60pbkLv-ZXCFjr5H2JpDg@mail.gmail.com>
 <879c23213859f24b12a23530d6ae849bbe504b6b.camel@linux.intel.com>
 <avxDmPs4rs39NC9O@three-body> <avxGoEVvohbK0nUS@three-body>
 <CAE4VaGD2idBi35zDQWCY2ybB0spz+tKEX5=59O5U5tBbjGuYAw@mail.gmail.com>
 <av2tdXOhCjMgLHsq@chenyu-dev> <CAE4VaGBf__ktY48MbL3FkG4TvQaAQDUdhRKphjivPuou_MmhRA@mail.gmail.com>
 <CAE4VaGBTfpHyZcFoL=2SvFf9-9tRxqkKUv4zJT_ae-f_SgxkXQ@mail.gmail.com> <7179817428fb6bb18878601ac9c6d51c1bbfc7d4.camel@linux.intel.com>
In-Reply-To: <7179817428fb6bb18878601ac9c6d51c1bbfc7d4.camel@linux.intel.com>
From: Jirka Hladky <jhladky@redhat.com>
Date: Fri, 11 Dec 2026 00:00:50 +0100
X-Gm-Features: Aa3M54qXSljSFDfapQzCPAkCbSc8FlLEzA20K_3dVwenN_K_IqnnQp5Qq9ocAVY
Message-ID: <CAE4VaGBScmAPG73wJjC_X_aXpNM9Uub1CDmkxpCov890tN1SUQ@mail.gmail.com>
Subject: Re: [Patch v4 17/22] sched/cache: Avoid cache-aware scheduling for
 memory-heavy processes
To: Tim Chen <tim.c.chen@linux.intel.com>
Cc: Chen Yu <yu.c.chen@intel.com>, Chen Yu <chen.yu@linux.dev>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	K Prateek Nayak <kprateek.nayak@amd.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, Madadi Vineeth Reddy <vineethr@linux.ibm.com>, 
	Hillf Danton <hdanton@sina.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	Jianyong Wu <jianyong.wu@outlook.com>, Yangyu Chen <cyy@cyyself.name>, 
	Tingyin Duan <tingyin.duan@gmail.com>, Vern Hao <vernhao@tencent.com>, 
	Vern Hao <haoxing990@gmail.com>, Len Brown <len.brown@intel.com>, 
	Aubrey Li <aubrey.li@intel.com>, Zhao Liu <zhao1.liu@intel.com>, 
	Chen Yu <yu.chen.surf@gmail.com>, Aaron Lu <ziqianlu@bytedance.com>, 
	Tim Chen <tim.c.chen@intel.com>, Josh Don <joshdon@google.com>, 
	Gavin Guo <gavinguo@igalia.com>, Qais Yousef <qyousef@layalina.io>, 
	Libo Chen <libchen@purestorage.com>, linux-kernel@vger.kernel.org, 
	"Luck, Tony" <tony.luck@intel.com>, Reinette Chatre <reinette.chatre@intel.com>, 
	Philip Auld <pauld@redhat.com>, Joe Mario <jmario@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Tim,

Thank you for the update, and for keeping us in the loop on the series,
much appreciated!

Good to hear that the RSS bound will be grouped with the other
footprint-estimation fixes in one series, that lets us test the full
picture in one run. We will do it promptly once it is posted.

Thanks again,
Jirka

On Thu, Dec 10, 2026 at 7:01=E2=80=AFPM Tim Chen <tim.c.chen@linux.intel.co=
m> wrote:

> We're working on a cleaned up version of the patches.  Will be grouping t=
his
> fix along with other fixes for footprint estimation in a series.
>
> Will cc you when we post the series.
>
> Tim

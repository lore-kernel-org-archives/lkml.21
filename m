Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796182176;
	b=qJpmA949NwYO1/Rw2NQJhu7oLt+u+arolEl0C9tJRM/4y5Tm4xa4+yddKVgcHAOvUaRW
	 A+ONH6FB8jyPdnEQ7cnnTfA/7kN+cH9WU7YJQU95cvyVigcvAEtzQgFeQWI8i2jNsoRPY
	 /9r1izRQyIRJKLF93da2UiAyh6y+24437F+swUY9uqvv1jHSSqF0YUES93zuns4rB2BgG
	 jfAJ37wqd90yvUfUIOWZphx6il0CqpTLgQpxmnIoL6bFRp9ergfhphXxXDTjcBkTvsABm
	 0EBS8oBbGtKoCTDZKcGxSP4SEahnWUTFh22cUds3DhUj7qCKhruCLW8mABtX4jM+rFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:X-Original-From:From:In-Reply-To:References:User-Agent:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=iB7IOc3LxqkZzf3DgwWQFh1dTGj0FgvwC+98l9AIeyI=;
	b=t192R1VwrbpLU3eax8PRRZkiS2Q56Wt0LpwFdxdqjIwnai6djek5GD8ab5lNgTDkxe/R
	 su32AJHrY2PGpTYB2oDk7qoncC9OLxskCA0jwuBhrCLIh5dPk44/ewVqx6OTSia3H07WW
	 w75x0MQc3JWg3/gBDM66RKlzW07GY3eFAy/AQL/AIUujKVQHP2LI2V+fX79p+wQUEzLsT
	 ULCUb8QKATdFWmIlWhj5gdw5CMIvX4nUovGegJHkLPF3rJPpRobg9IXJKuqiT6N4a2xec
	 hMe9O+r9WcShrctTSqDw/i9nCnaSMBeP0rXfKGaTojbmnSNUgYBqqiPZ2eQVKKI8zIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=MvTa9N2C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 265F5606A329
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:29:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 265F5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=MvTa9N2C
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b51389f58cso138404957b3.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:29:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796182175; cv=none;
        d=google.com; s=arc-20260327;
        b=sI7tr2niqCQybJgOgL+ZKT1qLeR5QLmMdgrB8+3yOg7gi48eBDMMiL1+7xGw2FRYoE
         xOnvxIMf0Cf9sp3AVdIKtcnM0kMIh1YugyW0wxnLYeaPvuF2+a5AjJvJxEXIJE7aFGJV
         rSd7+JY8COKAADkYb8rWZb4L+Sr1fs/BnZ2dGUvLaALtRHXip0FwXFJL90IdpsBeCzCm
         2LLQyewk45BDazV+XAD/UTcCuiQnfDVDthnAIzRmgI6ch6a0k4kmkJrXe6m2j7iiBNCT
         MOgESDVmbXjHapkv9lvvnngtctb0gA+MwusrlwB6hhSfsB8AhLmrnvhlgHRJabg+AeJl
         cqlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:user-agent
         :references:in-reply-to:from:mime-version:dkim-signature;
        bh=iB7IOc3LxqkZzf3DgwWQFh1dTGj0FgvwC+98l9AIeyI=;
        fh=/D39QuPrycqAMHNz2ISBt1yA6fiPG9/DYTncN/FmWEk=;
        b=bR234zbC2lsI7nGNbgIgb9C5SPeaWEIl0acffoH2fos78CuWEFAgpier2pncV7QtXc
         KZ9ED7O3I8JsoK6U3aRNozQ1ws9bdxzeuo26REWxKwVtwpWSozejAKBfs8Huz7KeKuZC
         uEm4wHhHgceUxdcBcA8NG85Mc3gahEZ+kfwvZYSpOSaCfa+Mb4ul+ayEOIZGTRCzC6Bu
         5mA4PEfoLsDnDrtJFNuI/Nbf5nTVKPnTl6GNMagKvz3i/x4kg7U3fjhst1lQ+ZTUpSWH
         vUTreYyqlaFcz76YNVvBVf5ZnMS0JV5+u+oeL/JltjVnJsYWT0Jguos5fmfYqjyfv7o7
         FoUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796182175; x=1796786975; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:user-agent:references:in-reply-to:from:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iB7IOc3LxqkZzf3DgwWQFh1dTGj0FgvwC+98l9AIeyI=;
        b=MvTa9N2CQchTSgBqfae3SksusOVcrbAlQkxBgDG7nzALvlc/DHWD4opnE6KX4AF+cj
         mxf76oDUjnHccKmEI479ErDPzHKtMduW2KGPS+oliJLz5r4ySw4ZqA/RLP1+28mPFks3
         TkWFWlZuu1BucQN7GzrFvf2Hy03d2pngw8kpBQuSyrEjeOMbT1/wxF+VpWahurmp1CTC
         sqYr6ZjlDtxOqubSUwRJMeUegfxI1xHswx75opjzT8+qTQvjV2JM2fEgRoYDVj0jfCxw
         Sn7I3XEjzrljgsnJHvn7veBYqhaqzq1nx4LFwTCFAJ27ee10oddoC7Moel5b+VP5uPsM
         jK+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796182175; x=1796786975;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:user-agent:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iB7IOc3LxqkZzf3DgwWQFh1dTGj0FgvwC+98l9AIeyI=;
        b=etMFFZqqAvFJTEXS6pdVuh9wH/J6k5s2/98BbFTUNHtsH4qGpymzOMf+3U1pgPIWkL
         gxnEjWUThJnnpux/bJDu90RdnTHppmQnA6L/kaw0/BLiMG4L6Kzv/ToGWOHgr/xHKMHs
         1TX1x0yAYofMySBUlAG2BRJDDODlF4mlUxFSdWZ03js8z9LP7qXmC9FpFRXzQKByb6PM
         L/CZPH8h7TYgGAlsfjT9qYAtdvp5Ui3wxGIIeczLU6zy8cJtC1HsFpdIPxLXL0QiZ7xn
         IlRWCWNhCks+lJJAp4wKHbPGmyb71tEWgIG7eGldZ9tF6tnHaNIR9ufbFzSWUjTt950Y
         j8cA==
X-Forwarded-Encrypted: i=1; AL+hErEJG9HiyWy9zFbzDsv53M1uuhIsb+CdbtubgOBojEwZLTK3GHHbbs4Eybb+Rn1k2Usm8tgVZFducjIQXLQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8IGcs1Tcqbf6kUju/40KPwj/anV/G7f8kUuXqpmmdNEEE9QaYT
	OAnQQuEYjBf2bb7lyTKCDv7o9P2K6YRN+8e2iWG4f6WQ+DW1n7nrafdGstxcyEgDg/XOwASn0NG
	2zoBLZoG/mQgKm0jrh5c0LdtZPF5AgxIO4HjbCZx3Tg==
X-Gm-Gg: AZFdTZdodFQTLZ4oROCkBRkgxx07KDWU+SxfpnBBnX7gN2wFRCn2glq0xqyjHQZhnAO
	cYU3PycWZ1a2gi7GWMqIs/I/FnSt9ZLhISneX9LQP+9H6gVRRdh9hUXOpy4gulO8GM5Zcx2E+Tl
	oBkdw8nwVNFvSoeIO9NDXwP/LrdC8QqQFjwCrzqQtyHyzHdneJ5Md3px5bBbV/nXTV8/IAgrDCM
	xruKu2+skZ5e6a/s+hPIhOFRP69cDTG7cGMFIHdJEJdPwBI5f4q0twRQA2R7MlLKFRnv/esAMq1
	9cj4x+vBOjpBlbEV39c4WpHwXDblCSqsl0wI/BZ+fhYqs1Sfrf9nEhw2k/Pk9q3War5btlU+lvV
	bDBqEcFgXKD/NbJo8t8a9KQ23M44+tV8dl+GY1g==
X-Received: by 2002:a05:690c:3505:b0:8b4:d8f1:cc92 with SMTP id
 00721157ae682-8b5204bb88bmr140281087b3.60.1796182175115; Tue, 01 Dec 2026
 19:29:35 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 21:29:34 -0600
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
In-Reply-To: <0305b6b3-8292-4a4d-a473-dc26a39beca1@linux.dev>
References: <20261119120824.13969-13-zhangzhanpeng.jasper@bytedance.com>
 <20261119120824.13969-16-zhangzhanpeng.jasper@bytedance.com> <0305b6b3-8292-4a4d-a473-dc26a39beca1@linux.dev>
User-Agent: Mozilla Thunderbird
Date: Tue, 1 Dec 2026 21:29:34 -0600
X-Gm-Features: Aa3M54pYsggjxD4MnuK4XStoCyy70WYD52t0R12pUj2u0KmvwpQsbkCzTw6h-bQ
Message-ID: <CACnXVnc=j1CNvEcsq_1nrMyV+L-mfvg-AEh7=UHrS+wKRXnNVQ@mail.gmail.com>
Subject: Re: [PATCH v13 03/11] riscv: sse: mask events during shutdown and kexec
To: Clement Leger <clement.leger@linux.dev>
Cc: cuiyunhui@bytedance.com, atish.patra@linux.dev, peterz@infradead.org, 
	pjw@kernel.org, mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, 
	mark.rutland@arm.com, alexander.shishkin@linux.intel.com, jolsa@kernel.org, 
	irogers@google.com, adrian.hunter@intel.com, james.clark@linaro.org, 
	will@kernel.org, tglx@kernel.org, corbet@lwn.net, rdunlap@infradead.org, 
	shuah@kernel.org, yuanzhu@bytedance.com, yang.susheng@zte.com.cn, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	himanshu.chauhan@oss.qualcomm.com, alex@ghiti.fr, anup.patel@oss.qualcomm.com, 
	conor@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Cl=C3=A9ment,

On 11/19/26 9:44 PM, Clement Leger wrote:

>
> Can you please factor that out in a single function ? both functions are
> doing the exact same thing.
>
Thanks. In v14, machine_halt() and machine_power_off() both call
riscv_shutdown(), which masks SSE before powering off.

Thanks,
Zhanpeng

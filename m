Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231040;
	b=D7vsYzJ2JMWG1vNdxdi4avacdXXDsMp62A7D2OOor/Cf72iZx9QhH+o/4MRke4+fI/iW
	 eh6Ty0YNIwfAcVG5+wzLIKBGvXxOOGkZlkzmNSiDYbq1qCq+c82O/uNA1VnmCGIs/1Mh4
	 zp5pNnbF0BOppKxVvTF8IkeDZu+o5lWgL6fP1old/s4+Rf2DPq0R9mjmP1craqgItr7eS
	 z1Y5+vbPtEZEzXpeOqe3Bt5YZvhazdR4s/O68NFEEPCGjRHexVR2XUMeUvodrh1JN1QnH
	 WMlwj1a7COgE+v1FVUs87BmaufLnZSjDitrMSm+CxBYgPyzi5sX8EpROsGHa6DgCLAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XKG91hnPcVKjSlRRXiDCr89GZ7E5KZ/mXp27L6ilK+U=;
	b=BgMpWHkiFf9fswKXqhLVis+7kSDXtVD4p87/UMMVM1DJL/fW87yhuHyeKeQTesrNNLus
	 OB0/5TKIhYBbu60f5xbCUzFJllIhiOJbHO0G9fV6oPBqMKhwwQRBe4tUEX/prqGqv7VTn
	 o0VYC20KTdluCoohiHckCqysgVX061X58W1Zyb7pkFM5F6hEEm/HP2l1lvN67mfPzSXLt
	 oNG7N62z0vzlfjjJOymjbhNUyIhEEfp+DR3g+IovkPYTqM0DSfzYBbLy4/i9efXGvQa3g
	 j6T7lq7OIoYwEdWpDOiC6KfJX6acRBEK65PZKa6W3yJMaaUvX3nWofAMEQJTvRVY3nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PdT5fswg;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25B05606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25B05606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PdT5fswg
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so713975a12.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 22:50:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231039; x=1797835839; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XKG91hnPcVKjSlRRXiDCr89GZ7E5KZ/mXp27L6ilK+U=;
        b=PdT5fswgi/keYh+N1huE5nyvL14fYxJ+uREmQTChrZjMlJVHxAI4TMOl/LkYxnMHJG
         c+wMk7s2Fwhlv2MwTfg23BlWd1Bb4S4MpI3B/p+QWh/NOEVspkOG5KnPNhJplWDZfDLU
         3r8/seWsP3ItFxoOVjsHOTt2EpLudlmgoG8s3P5jEhjKb65Lc3ml/pLbnPvQdszuWJbN
         vzrJSmGvuePsa4H4uq9jHlBBFiCGREpfttX/q0fGhzxoWcwOxmhCzz0UhUE2AUWzM8GP
         LOwTkIiUI5E0xw90UVK1d20/chJRGKdD/XUTsnL1B3xzvYEGOvCH+p8/2dwE5pvM8IKp
         LsIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231039; x=1797835839;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XKG91hnPcVKjSlRRXiDCr89GZ7E5KZ/mXp27L6ilK+U=;
        b=etM9RcAJ+CXK0U07VHceSFmu445SacUnctmRsh9s3WdcgKGbqLvrAgx3aEPY0Fl9ZM
         TWXs7br4zJAuLdwDvLI3rYfnZiZH3Jp9LjNvnFLRYl+sK3wi22hCHAk6KaT4xEql7HPj
         p+kcus9g/FR+RZ1r+NK3u7Yqnh/YSxjqUx3DFHkMuHjCwZD7+bxLMlZJCFf2sT3SbCqw
         15G6Bd35UWp0xiJS+7SjIxnVJi3apM7qZuNDuzkker9XU/3XEKEiGcM/gg55CVYViJYV
         hDmrBz5sm29E2I7epFhiCHOLSvq116cxji/he87PnNwDDzxL9pru4BIp8opFc/3dmHDZ
         PFTw==
X-Forwarded-Encrypted: i=1; AL+hErHJaS8F2+rgLbR1ODlOh60lGW//YXmhJuIYG58p/KTknXcOhV2khcxyA5MRVh8sYGqlZYdUJX/xWZnyYcc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFB0h830PimUcc3jsKyW1a393g83k5QFjZrMrPApgxx1cMhxOIp
	VTR0bEHRhYMvY8+gqCwkucVdfcFet9qLLbzsNLOKKLL9IUHxXBcByWri
X-Gm-Gg: AZFdTZexKL1m4HTjUos/Ye1cp8WoByZ+/3DfSvtkt46TTyYevG893XA5Nufrprbla7g
	2V7lpgNUOQsi+rLw//UwBk7mJ8tLQLRtPqDmImE6j+udho+aKfj0N5ge1TNmPLRRe3iBcl/Sr3p
	9Yuzrd+h+SeM3ywUnQXo3k2JC43jvkwpHNgP9HseTd/ACS89lcUFtN7cADA5yZzMAbkBOpZ4CKd
	khHWO3fUSbiXBE8bqt1uOcExYH34uJBl1fDrKe0vglaPiPtjDXVOROb4Lmhkrora2Oyx3yV5d0J
	g62SmsxNHMBwj7COhD2qRK4qnBjAWDlPXKHq0FqjJFgGli/jsFEJOUEd5M+bKd/Vr1bIY1bYXtR
	ol+++rgy0dRWHQm3/PDKKq0NSoXf+HHs9A+1IazCGJDl22xy4M9Obj+i4uB0IKpM2Y7pKlQj0OF
	2HmC+yanSlJsEaITmafDAG30pmIniQ+p/qFw5XbYI/IerY4q7Y7BjLyhcdCl1tUW/qrQotk/BIn
	QejD4gyqhZJmHTYps5tuKmrhsQBTqNa23nbDsPVZz9ovxcmtTdyuufksYHwpfJUCVQbgLYmMQy9
	5n906jMEbJ4l2f0Aq/WuclL9A9MerWnQn5cQ65N9qK+GHCFkfFRkZTN3DQ==
X-Received: by 2002:a17:90b:5348:b0:3b3:b595:2473 with SMTP id 98e67ed59e1d1-3b8e066ea99mr4748437a91.24.1797231039425;
        Sun, 13 Dec 2026 22:50:39 -0800 (PST)
Received: from localhost ([2.27.148.107])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b90fdae64csm3193711a91.10.2026.12.13.22.50.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:50:38 -0800 (PST)
From: Han Gao <rabenda.cn@gmail.com>
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Han Gao <rabenda.cn@gmail.com>,
	gaohan@iscas.ac.cn,
	Yao Zi <me@ziyao.cc>,
	Paul Walmsley <paul.walmsley@sifive.com>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	linux-riscv@lists.infradead.org,
	Jiri Slaby <jirislaby@kernel.org>,
	Inochi Amaoto <inochiama@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Anup Patel <anup@brainfault.org>,
	Radu Rendec <radu@rendec.net>,
	Zhiguo Zhu <zhiguo.zhu@linux.alibaba.com>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org,
	Samuel Holland <samuel.holland@sifive.com>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Vivian Wang <wangruikang@iscas.ac.cn>,
	Paul Walmsley <pjw@kernel.org>
Subject: Re: [PATCH v4 00/13] riscv: add initial Zhihe A210 support using SCMI clocks and resets
Date: Mon, 14 Dec 2026 14:50:27 +0800
Message-ID: <20261214065028.3392105-1-rabenda.cn@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214021002.2367357-1-jassisinghbrar@gmail.com>
References: 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sun, 13 Dec 2026 21:10:02 -0500 Jassi Brar <jassisinghbrar@gmail.com> wrote:

Hi, Jassi

Following a discussion between Icenowy and me, it has been determined that
the mailbox driver for the TH1520 and the A210 can be shared[1]; therefore,
please drop this driver.

Thanks,
Han

[1]: https://lore.kernel.org/all/20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn/

> Applied to for-next branch, thanks.
> 
> [02/13] dt-bindings: mailbox: add Zhihe A210 AP to E902 mailbox
>       commit: 093fbea62bbc
> [03/13] mailbox: add Zhihe A210 AP to E902 mailbox driver
>       commit: b4cfbb827ad9
> 
> Best regards,
> Jassi
> 
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv
> 

Sent using hkml (https://github.com/sjp38/hackermail)

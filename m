Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796256207;
	b=N2UMD0cuIwk1MfaAQeu1ZlMmkV8q8FGLVh01Y2IyF5EAUo/JNfkTmsXgdBkOCMkWgMr2
	 V81T1Jo+tU22DXjnqZsMpmSbbbUmSd8GhWebrhMbAgNKoNT4Ae29Pd9fTEEpvT6P8u1IK
	 5ln/v8G3IIm+fBwmvGAhegj/72KCBhxLJvO0u/1RgX2n7ZXEY6YJEnVLVGl19q6yqz1to
	 UiWrW+aakra/nY6rjZb02cVSEpQU2kp8o/6L3dN4zqwP999Vy4owibqGCjXHuPvf+h3vO
	 IEzSGG9T11EboaPQNs8lIk/lLIdeqb4lgulzdgOlfghgcJdbfGIicn3YUFNg8zKo54Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256207;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=68+SmsYhUJRSSKK5JOGSWyWjxpP+w8M8bQDu3l5yieA=;
	b=pUFnIl/Ma0+27coducCOk6fW7tihuYFK4Yok08BP68nRMZACdCnRmtY++r1Dq/5U+Q1J
	 8sl6ypebsOT7gP1byTu9GNyreb8pS33V1m9d6cTdauQJw6PcbznpIe2iKSsxMmN2B62Db
	 3m9twgiWqkeHWuJu+4y8trvmhKio3DBJr2o87OlsaqIWUQiJWJEBksQDg+tm58TsAT+9v
	 u6v7HL9rRSpcmOtKVkAPbbaPkvtaXjv80V5734gvBCNWhBINhptxo7nVaQ8xIfxvojOTK
	 hFOyuihNGTqs0jK2N+nANRCIS5+mF7oAw5OM8sUP3ik3/LdZcP4ldl4MHnNBwV49Yvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="Z2/tyy4X";
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E14606A685
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 00:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24E14606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Z2/tyy4X
Received: from pps.filterd (m0148461.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2LFQfn045497
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 16:03:26 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=68+SmsYhUJR
	SSKK5JOGSWyWjxpP+w8M8bQDu3l5yieA=; b=Z2/tyy4Xx7AN+LMdKtL7YJ1bI2v
	iv0yj1RmsJqSb8Q9+tkk5iiPFWa34KimU3R50Ik5lvi7hE7qQZbSzKVLPt+5Vtgv
	JH2QA0o1fFV44x8NANI9LEb0y/AhIe4J82bB0sAdTA4nUX9UofTUDBrJ/32XkoUW
	y4A6KJay3le6bwoF/DXP1rKqjNj+E/LrzWY6oqTRpZwBCR7U873d9wBkYMNUjUHM
	ImcnLgjJkn0g0PvV61Bh/svz9Rr6fy8L5tJOGu9Rb0sniRNhtX3zc709sQ1wbBAE
	qU0vapSp65TJlHo1RcEvszTC/CoVv1zNh/Axx4WLKfSm7tmnu2OqQy2Ztdg==
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja2qwba26-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 16:03:26 -0800 (PST)
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4b9fde3044dso100056115e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 16:03:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796256203; cv=none;
        d=google.com; s=arc-20260327;
        b=A9VnJpvpE7LtY0atOL9ebtmYaiwl4Z6H/lkKZfQh9RT+zJJQJLONIEETdX3pfpcobe
         yronTHqy1YNyJ66DZE8kRkTLdUrTfMobjMzdrTfaVja6HN8hpEyyH2gw5bfrfrJ671Hb
         RlByMyqiZxoyZbSTC62sIEZX4jCHfd5WWfGnQoXWLV9n4Ti1K/7b1jf7epOreorgYq7n
         UpmXIAaO3xlXR0aG6DBGRGFxqFgyctOzmneT8fOtFgpAusDU5zyG8FFQd361AHhwe8Y3
         L90M4TEWjTQWrtBL5cncPENTlY1fi7prXcjhE/OMcH3SuYKxYXIFhjZ9hfJSyvKTrmr0
         Wa0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=68+SmsYhUJRSSKK5JOGSWyWjxpP+w8M8bQDu3l5yieA=;
        fh=M/5TalFzcBVzQ41YNirTqztCcnBDURFAgiPlvcRhmsg=;
        b=rA99FImVWO0nBl+Y3WI0WK+A2Q2acixGSdAShXyB7DWC97cWHLQSp6YknLoNrN8ku8
         G2QwtM5j6kfMC2nhHpnrr378yj8UG/ANmMU105TkTrPvnYHSAGVVnN8FEm8KUGGF7Gpi
         btpokqpYIcR0oMw4OE5kCh4JX20TMzClUkbNbnFxwyMhfLBY/h5XcmHhDuhzy+UembY8
         aurNM0w9uxyrdBIpZbwCitrx+5Cmg21GeJarhHMpJ9JU+PhskfzXjxkw6nB3BZOHTsee
         gY0M5gP0gnCDx77zT89tLCs0IO4zmAHBAswLQpNh5lNK9eWLS+7pBYxZTH7P/kHt4WST
         7u7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796256203; x=1796861003;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=68+SmsYhUJRSSKK5JOGSWyWjxpP+w8M8bQDu3l5yieA=;
        b=v5HeJv81KkIEofEf9H4e+WbD6v3ER89tqHsTDC45tISTT2Om8uUzQj0jL7h/1yTJWz
         IbGlIMI8Iq6+OpXjhLOdPNSFeVc7egDNoSkmyy7Voxwz9yESkVVILbdtMNQB47rEZgCZ
         2bxmN98wjgeWxNIJY7Sm/SrNRQzwWJNE6O+kHyWDIP9+mRPL5vxHmh0Ka68e7WOIRHhV
         F9hfy//ZLPUHOlXfC5wEvyMHLdg0yROUcEzsYqGt9YygetcSaNIfL7XgbCboOvee079l
         ome4RfrR8yvzemvuaTPn8GWi8ASxjvBcwD+CPM3TcWwBtk9D6TgfbwCwR9HJEq9sIrha
         XTqQ==
X-Forwarded-Encrypted: i=1; AL+hErGAoOuuULGs3013bpgf5F8264rGZxHOa3hfRYBqH2L0/kXkVPPql6yJ6QS/IZ7Hf5JJRBEb6IHDgjyV8Lo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ml+m73Md//vmCQbQ2hPqSZlviwmAsRLR+rDx0z88zgM5ZR3ed
	hI1un/HziMsFmM7DuGmwzZyY3ii2v/MolziG1bIMdjqYhYPmD77v+tUGy6wEwGiPeHsqFEMIoGZ
	I/8nM4/8c7Qg88wt78svC/MNXRV9djYEGRC7Q31UcwrrM4VvPpZpLHYsKr4A9v7FVJQtko5lTqn
	WbTIvpToCfrmed4H3xAxecjOi5Sd0hHvRQZsiKq+4=
X-Gm-Gg: AZFdTZc7iRZbHojYKdV4ZLz700BG3IfZZ6OgSNglVJacVLBQRfR/6jEtjPwaLyCEdem
	qP2feP+0Uf7hGsDN76fQOg9zES0OouxJWYSq1imtdM0vRuMiPQTzlbtC9psITagp2ike7AhDXnW
	o03GflswBrdXJsfzIZmM1jCNLJhvOYaEnu4KSdv376/R6KrLmyzrwHQE9YsHyQHjKdwtjPPWxio
	O6J2NeUFPUIKOhdnQiCwbaWV7xtKpxx
X-Received: by 2002:a05:600c:1d0a:b0:4bb:840c:72f2 with SMTP id 5b1f17b1804b1-4bb889323a1mr809743795e9.25.1796256203656;
        Wed, 02 Dec 2026 16:03:23 -0800 (PST)
X-Received: by 2002:a05:600c:1d0a:b0:4bb:840c:72f2 with SMTP id
 5b1f17b1804b1-4bb889323a1mr809743375e9.25.1796256203305; Wed, 02 Dec 2026
 16:03:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <20261124221758.3230929-3-toddfreed@meta.com>
 <87h5h3irxp.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <87h5h3irxp.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Wed, 2 Dec 2026 16:03:10 -0800
X-Gm-Features: Aa3M54oYj7iVFfiuuHNSBlwNLmHRh-NNBUhtXWiafhykcccHIn_N_5X8s-wl1m4
Message-ID: <CADh2yMw2CgaPzcFcM4in5HHD0FPKWBP=gjPjGg4bu5AKrTUZow@mail.gmail.com>
Subject: Re: [PATCH net-next v3 02/12] psp: take the psp nexthdr from the
 packet on encap
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Boris Pismenny <borisp@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
        Daniel Zahka <daniel.zahka@gmail.com>,
        Donald Hunter <donald.hunter@gmail.com>,
        Dragos Tatulea <dtatulea@nvidia.com>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
        Leon Romanovsky <leon@kernel.org>, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-rdma@vger.kernel.org, Mark Bloch <mbloch@nvidia.com>,
        Paolo Abeni <pabeni@redhat.com>,
        Pedro Tammela <pctammela@mojatatu.com>,
        Saeed Mahameed <saeedm@nvidia.com>, Simon Horman <horms@kernel.org>,
        Tariq Toukan <tariqt@nvidia.com>, Wei Wang <weiwan@google.com>,
        Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
        Kuniyuki Iwashima <kuniyu@google.com>, bpf@vger.kernel.org,
        =?UTF-8?B?QXNiasO4cm4gU2xvdGggVMO4bm5lc2Vu?= <ast@fiberby.net>,
        Qingfang Deng <qingfang.deng@linux.dev>,
        =?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@redhat.com>,
        Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Matthieu Baerts <matttbe@kernel.org>, David Ahern <dsahern@kernel.org>,
        =?UTF-8?Q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
        Hangbin Liu <hangbin.liu@linux.dev>
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA5NSBTYWx0ZWRfX54HSlbMmQvu6
 bcLz0ruoLqQAGyAGAJq3MW7vRwmGnmC0Kxoo/M1wx+wZlyapggyC78fHwam25cfH7OuSSErrL4y
 2UHvF1Gdhsum17A56v3qHPiAxdvJyIc4JnTDXxtaSoBzqh7s3+2gHHU5WQeROKnNDrj6ksYLKpI
 hCKdxhm2I/MM4GQHLZ9w4n4yeHUfRvnF1ek/fET/DjibsMputZuz237AelTOFcrHnAvv5OhU2rX
 NGpnwL5A5ODYUTC8gjgDLcassqyapZlTb1cgjgWN5sU6cc0/Ig8thzmWOjfQQo6D1M9cO78a0zo
 4GMZ2vlTywabfc4U6IB+fg6EZWgWhgiCoZpgOSAQizZ7tI5X2159LgWNYIo7tYWr6RVFsyiUEZY
 PfCmvW5XnANGQFxU5S38tXD+iz/J0Op7RF27Z32cfaH+4DzO9spM/uvuLaV8S1SqCQsrvnCP707
 kUfWhqLGifY6hbr8o3Q==
X-Proofpoint-ORIG-GUID: i3wEUtskidABObLJOGKkiCf1QNlG2I2T
X-Authority-Analysis: v=2.4 cv=dK8zC+Zb c=1 sm=1 tr=0 ts=6b10b1ce cx=c_pps
 a=Ech0Gv1thIkdqUNjVc2Ehg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=03ozwUkBphtHgyqjj1sw:22
 a=XEh3hdKRZFx7iLl6bzsA:9 a=QEXdDO2ut3YA:10 a=cZgK7WzY9ta9U-6s7oqD:22
X-Proofpoint-GUID: i3wEUtskidABObLJOGKkiCf1QNlG2I2T
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA5NSBTYWx0ZWRfX8JClj5KNuOu1
 gVcIIrVdUvuBOv/UROob8FpBNTxaE3gERLDT/FzBcHA0kvrSNEoCnRDYUsqKZIBcr/7puGSWjiX
 jb6TVbgCzk8jplPRjuP/iYQzOassGkc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01

> Wdyt about adding a helper that does source port selection here?
> Then pass that sport to the psp_write_headers (unused argument btw). The
> block in the header writer is then just uh->source = sport.

Yeah, this is a good call. I will also clean up the unused sport argument to
psp_dev_encapsulate(). Coming in v4.

(still looking into the perf questions)

-Todd

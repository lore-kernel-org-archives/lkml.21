Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962947;
	b=YGMoHkui7TyCPgOU/mhGiraOZkAxBCdbqvTK8PgmEdo2Jsch2hinvAr1gMmMq55PCFhb
	 36OIQ0qih607cH9yqwXs/BC7USbkO9Hs+yVGUtVuNvwhyIDL/4aTVn0Q+oIJLNN++AHup
	 tJTLNJNBGDlWHqIjKpcxrft/lw4EKYX28wbFio2+F8a1xBLj0lNHF6x0pofBC48aQNttW
	 7m37qKzzJQRdQvLvvabHt0I+/mLqWxi9uN/bQgZsEVxDIfV3MAmA9nUvmISz9tp2nSWop
	 f+cKH40kkOONdDNlUBKKJ2CmhP+p99EwxmLC6GPcG8nERPePoULcvHDcLvAfQYK1glg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=X7Rc7l1+f++2SlUcYMW72BDE/tqTiVxa3ft8LEU22ew=;
	b=S3X6QY13c9JrnqoF/ZnrQJ1fegpYeRYQMLE5dL+Ww/oHlhtM8kYuahDv2+OG8q6BNhT2
	 kwM7Rt0MVyWg9cdsuiUUtZl6pu5nBA47DaRnSHEAE2g9sJVRfRc4fCpyjryb5kUCoI4s8
	 HfVFwrRW5kjhSG/ljeITu6Qh8t4YdpwEfMO0y6LleCoquj7LuJDIoZBefNhIgC6VUtERa
	 AKEWQlT97HxBZvCdhDShpMySdESolOAjF8VTcB4mPmwt0/YyKFOnwQQ51STVHMZ9utJ1j
	 1ECU9Y3oioctyXEpyps8lN7QSA8O8Lzm4iXdiIbirqR8vwQpQ2DdqoWgW+PYRy5t/iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iz2INOaP;
	arc=none smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06B1606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A06B1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iz2INOaP
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-990fbae94f5so163731241.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:22:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796962945; x=1797567745; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X7Rc7l1+f++2SlUcYMW72BDE/tqTiVxa3ft8LEU22ew=;
        b=Iz2INOaPB9elBbGpkRe/l4ehsLL4ZWmWmSZGlzR9av46uheBrcFNfv0tuGXcGifspD
         xki3xWTRKAGSwot1fOVR/49CZR8ktCnMYdohJ29b1wu6MdWWWhtSMGIAdrY6ecFHTCi4
         Y/I+TraWgxF0DQhk2tming00TNUg0xxuOQtVCzOwRv/0/nWYUecKaUJN1pLqXrtMV5mZ
         ZpqOTcHJqSm0W2ntyatgpRWrnpRBA3Tuc0jbCZXflTLAkoEcCRlyIjL/IEWXCFvNds4t
         I4D4ik+0C/7lOpOtDd54MuuzAr4MtA4WqQSSJDxROKuG+XsKtnn/Tz+3ftndxB1kNxJ0
         +sJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796962945; x=1797567745;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X7Rc7l1+f++2SlUcYMW72BDE/tqTiVxa3ft8LEU22ew=;
        b=Py+BYX5gEGH3mFxBPOyMZAMLNG/ywt4JoJ1foKBPCkN5Y+g/vxtaid9ESdJMirgxzL
         WQgFmSDQgORdIKy0O8Zt2HRbItAgeMgl+Ealr7Tai5soLDEG1NXPLODddmYjCYlDE7zG
         AxAuoWCRbR3KfH2qXI+TxCd9XxHT6WAKrzeF7bXQQh2btcfrLkLcXJ8Ti1c5O32UcAj1
         nyJCtBLgly+z6qYtp0xAeatdh5zLxs4eyaHNflquviKrhYOoPDeflNpzu0tMmORp3jZs
         CGhDks/noCk0lBOZeXSEldeHbX/CrI67pGvdu0ZHJ1Es7rhSpL2D5Vgt+iKhEMpI00ia
         VmQA==
X-Forwarded-Encrypted: i=1; AL+hErHhPcnFso12DOPwPvBwgmETcyEH5/2wMEG8+nhp3ZQGy/1TZ4a82MIZg7YAm47T9dotlJpIeMVTiQyXFD8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIScbFjfbtSyJUXBMrXS3Y11aVvk9jaOkaQtWgdjYANxc9lK7S
	YE2tmsrzO6TmNvOiTTVaEn5AXnQjeks3FVQ1eITDcEzJhAkUkWClRjuK
X-Gm-Gg: AZFdTZcHjuiCWpN3q3hHGBBjBR523FO/OaRtp50dY+Bi37cd8Q4F24wffofsNRg5ziW
	mUzZtWonJAaWuIt8MzM4RpmtVf8fNMzaXthMRBjeEDzODvlRZcP8qQvx/3WCnaeVsqogeHzGGkc
	DmMpYlH+ukoOTERefXVrIJiiuDgeeV77bR6kPGc567WNjhRzFWJSSvwlZ8oTFIiMungi6edxthW
	5VH7dAcuspURdX0QS1095NLizTZi+ipN62KdBZLaAWB/py8VLEktHnPh145XE72fOnnjVmo14d/
	RsgQ+gUmgr5TKxsOvaN/cUmNieNLAlFXwZxMbmNLzlOfpmdMxmriEH/O5lTEfCdSvZCi1UDLw0Z
	Rmu1OrCNya1ZKoppnVf5AFzc6zsFtHCr/WmKmyY+EmE+qncwBwUxqXruRGPvCLOFtebxbFr4kQm
	hDlMueWF6XgzAaXQxEPTjcFfN81DtpSxiZwI/AKorkNsJyy2DFEmBEnplGyJlLyOgatWluefs1s
	jdl0O/yPm36wwTaSQcMfkufUYnNU5toXlTVKKnhAR5MV9vqjbDHuuxxOxlAYGkrdoci6wFUfWxW
	O5nCPE2FoE0XOBCY5jqLxGHcq+hzVAVSroUNz6srFJJGFOLZzmXXQn5RQLA2XAOTMoQGQ9OvTZb
	rLLSiwXluxCMZCv38LJIWHUSbJ0r5/+YlTPw=
X-Received: by 2002:a05:6102:e12:b0:7d2:8999:7393 with SMTP id ada2fe7eead31-7db72d7741dmr1194981137.2.1796962945399;
        Thu, 10 Dec 2026 20:22:25 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72e4d60bsm576996137.8.2026.12.10.20.22.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:22:24 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 20:22:22 -0800
Message-Id: <DNHM77LQM2YG.39LDH8WJ0AC1@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>, "Eric Dumazet"
 <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo Abeni"
 <pabeni@redhat.com>, "Willem de Bruijn" <willemb@google.com>, "Simon
 Horman" <horms@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Shuah Khan" <shuah@kernel.org>, "Jakub
 Sitnicki" <jakub@cloudflare.com>, "Sechang Lim" <rhkrqnwk98@gmail.com>,
 "Michal Luczaj" <mhal@rbox.co>, "Mattia Meleleo"
 <mattia.meleleo@coralogix.com>, "Kuniyuki Iwashima" <kuniyu@google.com>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf v2] bpf, sockmap: Disable the stream parser
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Jiayuan Chen" <jiayuan.chen@linux.dev>, <bpf@vger.kernel.org>
In-Reply-To: <dd5c1c7c-354b-42ce-9e71-25c76c044a75@linux.dev>
References: <20261209094532.72177-1-jiayuan.chen@linux.dev> <DNHCB1ELJQSW.A9T0VTSJJKCI@gmail.com> <dd5c1c7c-354b-42ce-9e71-25c76c044a75@linux.dev>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 10, 2026 at 08:11 PM Jiayuan Chen <jiayuan.chen@linux.dev> wrote:
> sk_skb verdict and sk_msg have real users, so I'd rather not disable
> them. How about disabling only strparser here, and fixing the bare FIN
> case with Eli's patch? The rest of the table is not strparser related,
> I can resend those fixes without the strparser parts.

Can you disable most of the sockmap and keep sk_skb/sk_msg only?

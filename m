Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739692;
	b=MTq/y4ALbow3MKblXFiMQnwwWAWpAkWeIDD0nLQzuDMGo7k1uTd1zBA6k9Fle0VxDYTl
	 WnaWl7w9jJKy7ZHBqkIDAcx0irSu/RkW9VQekyAM+/XP1EQUvjSP1jKVM8RG8XNWOAgaP
	 zzGZzgXOnK9dLszjxCMpEssVM5CWQCzL9T7kAHI5gpccrL34K39VSZpcZMWmSfKBEfgVh
	 PdDmo1rbU+WkXfchUxCjmbFelrWhPljbr8Yc+Az8HJ6weSIyphsCLSQkXHf9h1nU+eYyP
	 UhjaOU+j8L8699479DuqTq2/3cWoEDx9O4N2Mn3I7ytoPTSR2HEs5apXdtepxpv1JXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=reAP/YWRn3+0xrD/pbtKWS4wi3IGQEmwmwO8dtRR34A=;
	b=YqADgSVhBvY8nUrobruQEVTY12DovzwqJJahJSOXPBrUZL+/i3gtnSyG0dwa42DBV/Gx
	 iB6W4jMQOKUVeLNEooIGcDIdOAYOv+c1aDjkIKdpfb6qPXtoL5nwxZAv0Zngxy4YV5jU5
	 MmPhuIuukJMcgxjDFuI5d/Z/S7vTaLlJ2CCwihaVDLq14e3jb/jcUWTVzSkC85hC5woWk
	 Gx/nISQKrCOuYHo4BMRGS1aIAnGCtgf7dS9R1lLROoKsClpIS9onp7TNOw5SUx/rM6t/n
	 WjIOjLblNN5DcTjTDICMAv2oT62f1zg8BrOT+fO91PRKEkMEjUleBKSxxLJ7U9AgGOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zukJIWyk;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72025606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 17:54:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72025606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zukJIWyk
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f157907a7dso3204349f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:54:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798739691; x=1799344491; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=reAP/YWRn3+0xrD/pbtKWS4wi3IGQEmwmwO8dtRR34A=;
        b=zukJIWyktLYIBim4iTvGBdc0VlJZl2KwEjl4ICR8VzzZay4xyFrpDv4S7O8/aPCWyy
         mMnUmmy3mNtoUKabMF8UNHNAxDYYldsXobEsBvwwZ9yvxHe9QGoM7K1/nVVED3VuBfxu
         furLEucchoBB7HfpC4e9je5mBMxLFaE49HH2Rhxwc1ROqMvpr34UydCHFHLMx0aBsYNB
         9AMyOWOPSAEkuBI5P6ot6w8oiRHlSk21bDQPgyJVmLZd+Jy8LYfxdaMBZhyTuXE7U2B/
         2+x7vmUVdLVqgzcgNTXc/nAwSYEEVzKapInlPtfLOQ0+xbtwE9FnNq4GC/9iUhYEhLWD
         +oWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739691; x=1799344491;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=reAP/YWRn3+0xrD/pbtKWS4wi3IGQEmwmwO8dtRR34A=;
        b=pcRg7O0Rd5Sdu2UyRzD70Ecx+wAI+oP6BAZ+wOxzVd4T88rH/tC6TgxgrIrk6GpdpR
         HkiMXIXx4JzaAsGG5WrHqa37y4Go3cFN9faQbbzZgHRAGYix7ZyAzsK4wgEgP8YdFIKB
         YAxVMSDjju5jq4YCq9qVKQZAUTe6Mnu/1kv+k1TsxzyiY546fhAMKC4W5b1nxp+tsmwR
         O8t/G2lK+MR5LnxJxDFVENjojH5ZsdXm++AOOt23pC0yb6grMZudQWOYkPiR95xqlcL9
         z7cXe/oGiUesVLjBzXUncfMoMwoz9Vw/XpPU1z4S2mcTWfECKCktNNIhF52qkCfgMq1c
         8YSg==
X-Forwarded-Encrypted: i=1; AL+hErFN42EJ1zA1KZ3qRbwL+qt0SYv70TBCc0IulD/6Sm15siTDXHDekNG6+HOY8S8htTQojMMQK4Ip1eAm6wY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkQprcPSp71V1Da9RxOeoGBYmA1OXcXfXmHpcGnLJ2H0bZk9qO
	/sROaVs3CfjpmvuulTpveSg+bE4EdTJfN8Pgs0KQQCpbS/vZsU6xSjlh
X-Gm-Gg: AZFdTZfYP9TNp05sibEPwueH1H06gUpC3v2G+3bOYWYE0FSMdD9wK9+4IZUdRjL+ESv
	FGQdHn+Rh0MaUp/KVrSPNXcn5aaC/OPIctbqpsVSozmsB5Ozv121kFKqcb5b/QunDUT6EX2spLO
	OrkXJgUxyVxLN8f9/iHL3VmjsyZ9DBfWtBCn1ykaDRO3+DxNr1FeQbCurL6JD2o3fsY70Qk/S0L
	AyvV5G6D+gR5/FmY50AJevGbyX6FxlkaGwX/RXraEyu3R7vmVKVmRKmome2vUPv2JzU2iq1bXyb
	3Smhne4lgjdN9iUb24oQ93mppsaRH6ygEcGQkjFh1YMHCofp/SAPVPC34w6SYIGat9zas1fc+qQ
	15KC5QgnHLox5FLzXf8w45aA7LTTUCXG6H9MbhlxkQDGfJddstKTAO8kkgofSjvN2R4CuASfivJ
	L5tobD6tUfO82gpZj9xipUDTPCb651YHqPX3rZuiHvIx1+zxfaP5s4cMSwmNp45ODtsqjQwMkaO
	7g4XM+HzWktcxivrYoIi0FRUxNpBmnsQmvGpoljXHps2At/qAW0FOOQDH7I09lpWYxDAgbxmPDJ
	e9r4mn3lqlGDkuEzsNoKCtmggsr7XT3cJhbFMAHLhwQ4QMtSLLCIu0DkXQ==
X-Received: by 2002:a05:6000:1883:b0:4ef:f89e:1d2a with SMTP id ffacd0b85a97d-4effb7b5f1fmr45795881f8f.7.1798739690676;
        Thu, 31 Dec 2026 09:54:50 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm70246714f8f.6.2026.12.31.09.54.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:54:49 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Luka Gejak <luka.gejak@linux.dev>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH rtw-next v3 1/2] wifi: rtw88: raise the TBTT hold time while beaconing
Date: Thu, 31 Dec 2026 18:54:49 +0100
Message-ID: <20261231175449.4090032-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261231142308.94115-1-luka.gejak@linux.dev>
References: <20261230144342.3746453-1-mehmet.fide@gmail.com> <20261230144342.3746453-2-mehmet.fide@gmail.com> <20261231142308.94115-1-luka.gejak@linux.dev>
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

Hi Luka,

> Maybe skip this second call if we already set the hold above?

Yes, both flags come in one call from ieee80211_start_ap(). v4 will
set the hold once.

Thanks,
Mehmet

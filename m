Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784297;
	b=wkI/cMKC3IyiNsMahX7pklYbvnYpmavc+S6p5HvKse1mfD2EjgZt/jZTuu47+80kEDbN
	 fT3pA95PkBWCUklLgIOnTQt45PKewelrlfHCK0OU8D2+VAliZfNWyznd9q2LxinHxTzSD
	 /5yUAt9f63Sj9kvFRaZ78BHeQjqCzm7mLuIFL1ET73mQZuMH5IUkwWqKIZESMG/rnmVPW
	 lqKQwKukWn70OhXHn0SbUR0QuA4PRJLW9JzMN98fS2qWb2ya0QRLi/QLrEsYxtfu6WGe4
	 F/EjorB+uuIZc0voui5jKktzbadF+H8lkZpm+uY7YjgaE+KoIQnkbE0/d0o9NQm3eRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DvT3rir7z9r+9v4/zaOX4uduBmAyfOvLA4E8TYGDqYo=;
	b=JuIMOMkNFZyZO7xZ5zWGB2Wks57gB9rqTo5vGio9F54ljQSjEbLHaVyvQbWfoZrc7OS4
	 c6b4CEoa1s5y8ciDbLi1O6EXrNhnHBGtoLkWSEBJEbsI5QU1excRkcTWW0Zs16iX2Kwbq
	 HKa7UZqh7dghj0o4SFZ1H6mCfl2NC60x8s+IVnB4RdBQGR4Di/8GSl6mTg//KwoKEM+0i
	 vEr0ul1OcSOjwazU5EwXlbpnIjIumzdMEFjLQSqjbcHBPnBiPG/TGcAyljibgjX7Y7f9l
	 6/weudct0M9gYrfY26Tx/Rs4ZpHkQ5U9TzP7KfiOEQJV9UsIXGCe9KiCVeTFU8Zf4kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nj4YBANR;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7165606A320
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 02:44:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7165606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nj4YBANR
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso272157a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 18:44:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796784296; x=1797389096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DvT3rir7z9r+9v4/zaOX4uduBmAyfOvLA4E8TYGDqYo=;
        b=nj4YBANR0QLRUsGwDOFaH8ttkzb1Ck2hAmdvygQ+9xFb/d+zB/HjMVaFs0D239GSiT
         JdtKdWBXM7ten2HQkdGW8ARAjK95od+hhu2q8c99rfnSCyULXk5WumFfRH0DbKYidZTw
         hCBSyzXoFY2fdMSeVori0joZxzdEQ1Zf5GKDJIzasuKyV8bbFRj70hOnW2icZWcpbYzz
         7JlOsNYmhb6psnVMH1jBKGc8VuUY3+qbvJ1mLuguEEHW7KTiJBsfZdxx9nnAabrr3gYB
         4zYSiwGhz1rJ7CcVZwZrO9pl8yGi/oCSutOzOO4cZ2vaU24AixIu3/YQnOc4YAIHnyIw
         6LFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796784296; x=1797389096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DvT3rir7z9r+9v4/zaOX4uduBmAyfOvLA4E8TYGDqYo=;
        b=GRZ3B95B2Ge1ScfDx9OrP9vt9PS25xMr4IRJKX8qLZlCZp6xbmgslsWoNMhAXrHD8r
         seAobr1PglZhZiuoWisJobHprt9EAWlyPiwutRKtDlKDB5uvL+Rt6LAf8BsIUE9NC1Jr
         fEmf76+TGZjG879TE1eGM8vr3Wkb4PghLOD75yetKa6uKQyBfUw+5FgIUtUwBpRa4N7q
         +h5Ctakki9CmY0KINJsV8LZHhLjVDhgcCHrhUVHQRvohwPJZEwkqn+v6KJsR+yRp0J6V
         kLLdnu8Om7c8t39XiF4sdnXnj/JktZc7ABnXzYfV1AFXWLOy4zlhfbpl2IEEjwuFN4Ov
         qdhw==
X-Forwarded-Encrypted: i=1; AL+hErEHquSRC1ZGxFqouiOicP1lfTDFRALK3h7+LDz9TjQQpTYnaAlspunOEM4uVdQCdB/5kv7RqlwFcUb7sOU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgfrBv+/FxfFEkDVKkgq2i3lJLduM+T1Bahy/n3HoLD+4RXXmQ
	mCJz/NCKQ3aj62TyKFvQ0lYEGpeMQcqeDyvtkCR2PsdvMldGu9T5+TGq
X-Gm-Gg: AZFdTZeNwhdnJJCKMMmiT2PLMUpCiqs+OB1ksYNjoJ65nFd2CPeletqD8/PI5pidCO6
	PWd+eSUiuhK4APF7ufDqJZ9U1gZHwZzrjSkTBad/45Hcvp6nyLpVz/NhJ+9auzWuLX2i3DPkbRj
	dLxsMcrxCTbJCMaskZeMmtb0uylUw/Dtdy58Mo+T+vMFW8Fa8yAxXPFG8Ymi/BNZ1dwWJOzl+i1
	/7Dbj7hCKeNH6rREuvv920aCYBzsJWudlpV+xdEpoOD7WmKfC/Fl4minqFl3tzBbtFZ7vhdRLJL
	Ikx3KXsGq7DD7RiTeberytEn90GLeDFndj+ha0KnH0eG4e4fUuSS1SL20H2czN/xgMZnEanhPw2
	Sv2JNZW7MS9eQg+gokYSRm0ytQ7uqP2/LBCNI3dkV0TpzHmYMmEQiBA3euI1SaOrT+xbqijd6DK
	G7f4B19HS92Pt89LENhmEHCh2UhzZ/p0Gd40sNeXDd7KSBLnsjYqTLSgcHmXLiRy5bq1WE+pzhy
	L0v/REe3RoJx3Zo4BmcRPNd8JYHsnbjLShO7wNTzkbAspVH0MaGy4uyOmJR9MtbZYPRk8IK8iJ+
	b2h9MzfNiEDTBvOBLByHQXwKKi6IdZuLbEesESk4Df59/9XqkvFkdAE68E1T+47MQJQ8Bg==
X-Received: by 2002:a17:90b:384c:b0:3b5:7782:10fe with SMTP id 98e67ed59e1d1-3b86f7471e7mr1711782a91.48.1796784296092;
        Tue, 08 Dec 2026 18:44:56 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc7e66sm6587690a91.11.2026.12.08.18.44.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:44:55 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Ryan Chen <ryan_chen@aspeedtech.com>
Cc: Borislav Petkov <bp@alien8.de>,
	"Luck, Tony" <tony.luck@intel.com>,
	Stefan Schaeckeler <sschaeck@cisco.com>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	"linux-edac@vger.kernel.org" <linux-edac@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"linux-aspeed@lists.ozlabs.org" <linux-aspeed@lists.ozlabs.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] EDAC/aspeed: do not fail probe when ECC is disabled
Date: Wed,  9 Dec 2026 10:44:16 +0800
Message-ID: <20261209024416.1551970-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <TYZPR06MB7920E0F8FBC963EE914CD211F2562@TYZPR06MB7920.apcprd06.prod.outlook.com>
References: <20261204005637.2354401-1-ericyunlinchiang@gmail.com> <CH8PR11MB40343352584477366613868821FC4A2@CH8PR11MB403433.namprd11.prod.outlook.com> <20261207005355.2257138-1-ericyunlinchiang@gmail.com> <20261207011509.GDaxYInVKeePRqcpkU@fat_crate.local> <TYZPR06MB7920E0F8FBC963EE914CD211F2562@TYZPR06MB7920.apcprd06.prod.outlook.com>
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

Understood, I'll drop this patch. On a board without ECC the message
does what it is there for.

Eric Yun Lin Chiang

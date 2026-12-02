Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170825;
	b=hBEpNQjlN7cqMzMUhZ30Vs03p6d5DCwz2U3usP/FizNe7oJC01cL91WkKd4uMFJCk6GK
	 z8M0BM/lXms0Ufi6fBraxiCSpGvFrMb0pREpja7IUd7UUjiCptKyX09vWxqgRoHybS0+7
	 GuqeGdhbF3yEOzb335Kux+ogZVDb+tWeu7jG/INR4cE3DHDxzg2J0oINfpyE7rSvdBaYN
	 Q7lM4eTyxj+U48ZS/zgrJbvXrAYVire0seIgDW/7h/hZkLKYnGAtCUrq7WYTPMAMg4+GL
	 WBCrgp7dL8N3Dpqsh4Rov42/iQGOkH0hdfVHZs6V2gycxYbbw1sb5L6dskNFX4mqYug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=p6gaQOCB+dVUOE0hDYc3eBY3LPX7Mc3Yl3dDEgDpBng=;
	b=ikB1/h1E8b5sWNqVYACOf5V73i3XMWwTnhL2MCR+MUUfG1ohT0kcYCH00ADA/560Lw8w
	 0gCzW+yEkTX9C6ruOw2i5QNNY4ix9m7Tgb6EXR99YnNUx8rBcVefHccIAhNp/fFPwElr3
	 5ZuEHithnZjlRJdf8gDSgvRFwdAPSNMJqbhA4ySweH+FPjH/tMfRUsJY0NdMKELS6ziZf
	 egP3wJikWxMWUOwK6BJOyR5Dc5w2FxISH6OWQdKJ8mlk55tQGJLFIGCrbvdyu/wPflWCd
	 ROFLkvBvMg2wD6Cz8dYDu/qYOzheY56yGPHsI8rYAsf5upj8BfUk9COar0KEb0N3htQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u26daS3L;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE7560A260B
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 00:20:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBE7560A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u26daS3L
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso5515919f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 16:20:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796170823; x=1796775623; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p6gaQOCB+dVUOE0hDYc3eBY3LPX7Mc3Yl3dDEgDpBng=;
        b=u26daS3LMa9sdyQzCMRhVyAGpc2Kvk/zHoYtznfGVIoSYNtHbp11RqIWYveQ91o7sD
         SQ7Kp5Tp3ZMR44qeNU+ufNaTvtxHQ5qo3Vwy0ZCIz9NeEcX1rtgwnSGNbOMO4J8p5rCN
         xjf6I2geiiHQiu/cL7mMPz6aqaMAL5gp3tujd3lurLWMdQBXycAT8i9Eul5IJPhrvDWF
         jpn01rc46LFiqoiRbqY9KKcm29Dcyr3NSr6nGEBtwdA2C81bdiSJgRhxC82nXI1pXm7Z
         p/zoBo2AiIG4PRVAf8Xf5ENpaWH0AIsUefe2Gb0KEK7ojVta94ujJUx8b8FRcA7ozlEA
         MUgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170823; x=1796775623;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p6gaQOCB+dVUOE0hDYc3eBY3LPX7Mc3Yl3dDEgDpBng=;
        b=FXSwljyBG8pZYOqhEGz2TRhSwJ9yrXXhii+POcGEkLzOkBkYcS0jbC+aeXGSQU+ETt
         SsUZd2leM7T8a71jUTcQPkEo6ZXzX3T5TE5CU7/xH951QQ395V5McGqzFb2ttAMaA6TJ
         CsNa9pXo4w5VvB2vVgWuxR06pqXPcsfGa12aIc0TgplAhyICSd7YHWtgUlOr1w5ac1r2
         eajEKNogZQg7lKKyFwppCZ78C5Kd6zEHbnbBN9VXFjczmqNUzUq0iBPR30hfwis8o9bS
         VEixwHYMhQyg7y3JCEAdRqeUb+8vN9OFD03lxqDNM9DuBRvqTurUt0Lq/ghdz41pNzBT
         2QFA==
X-Forwarded-Encrypted: i=1; AL+hErEgA5XODZC8bbcHosGOC36v/qmEh8LJz69+7p1Z0ndfpzMEMzqY9b/7lC9saYvDcJPa19z0bpcwaHDs4vs=@vger.kernel.org
X-Gm-Message-State: APuU4Z88JDSLjD7T28UbIz8SjrqPVZXkfROZnJLWY+LbHdUHDZQBIJak
	XPV63uc6u3UMcN9W3N1LGmeHDoiPX7mDS+gnHhOCIvO8RQGiqQqXLVGw
X-Gm-Gg: AZFdTZcz5dZlUxQVZdUZRToAV2SMCzH4r3Bj7Mgkb+0XOZ/BuD8X8yDTH84N0wTv4Xo
	cH7KTGJ4olfWfDCZxV3pvI0cyOZ/+G8P1wcJE7sMcdCCrdf1PDwcErV6c6he/IIqnI8AH/LP4e9
	eQTi9aM+F1sfISb8DQWdRWKOrv+NZ0ZzBHd8VEirGl74nhQBSnHBsiY5aklOsIvd0dSUC0qeE9t
	BkCmaVeaHfAguqeSeLDPiSNHlTD8uFhPyurLVrHM0t8DMe6e5chxmiXm6zaWtzR0y0jn+vHiEZi
	bCIPdBqwtdqAW/18do7bgRNpSA/9nX2/hU/fB3Mu4AcYn6uqLxDYikwfLix5Q9/mcRE5HTWG/ke
	dggpWs9ZSMWHAlg9SHK01ew7gkhk9+4RtGzr5hTI2FgFzYSZmIphddBDgiW+35PVVA2ihcXKGkK
	o4XimVfPLuoPR02zuLQFoZXd8os59MyrqOc3uZjIr1idtLCXiuYpYsDV4Ge1jwfHSPojrWpMAN1
	lvtmlVHzHJfzA6aWH7NYJh1v/vv4adYMLbDUJmUHxH9iKlvtdgxJa0N02igIHANsh59bM6xVgdk
	1s/qf1Jkfj1QEkPv5YLtlpVDqnaQJtl/bPcMHZmmWxVwGs1SC6dgU9ndCfzoDZiy7V20rEwg8CU
	=
X-Received: by 2002:a05:6000:4028:b0:4a6:bc53:246c with SMTP id ffacd0b85a97d-4abb3956374mr76154664f8f.42.1796170823193;
        Tue, 01 Dec 2026 16:20:23 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm84526840f8f.24.2026.12.01.16.20.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 16:20:22 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Nikita Travkin <nikita@trvn.ru>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: qcom: Add Samsung Galaxy A3 (SM-A300F)
Date: Wed,  2 Dec 2026 03:20:19 +0300
Message-ID: <20261202002019.441326-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <f000471c29351b76da4ae9b68714c1e4@trvn.ru>
References: <20261129001334.988276-1-vlwwwwww@gmail.com> <20261129001334.988276-4-vlwwwwww@gmail.com> <f000471c29351b76da4ae9b68714c1e4@trvn.ru>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Nikita,

On Tue, Dec 01, 2026 at 06:41:54PM +0500, Nikita Travkin wrote:
> Is adding a new dtb actually warranted here?

Fair point, not really. I checked the downstream DTS again and there is
no real hardware difference beyond RAM size, so shrinking mpss_mem by
3 MiB isn't worth a separate DTB or risking issues with other modem
blobs.

I'll drop patches 2 and 3 and just resend the MICBIAS1 fix on its own.

Thanks,
Vladimir

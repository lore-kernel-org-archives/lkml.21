Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798668370;
	b=Hv0lwhw1z4wTFPw+kSAcp26RSKkioRnt0kTTZWdQvzbJKchoo6SkI87jJo9nMBahsJbB
	 EzZkVjwKvVc2KEi3YqCP31qqhb7ZnFVbqc0WasT9Xh259pG8Nk3YPL5y4Jb7nc9CTdlIz
	 8NcsZ5gH6mj78bArUuwvgN7j1mTlisHIgj6U/KKaymy10nTaOmGz2YuWr2Q/HqNMub2ht
	 emEL6v3K1Dz+Q9AtlsL1nB31cdVB1cRgMvZ0PgfJkh4lqNVimF+AO6Lwz3KGc6CH0CRSE
	 XisEk3aVSZR2aMIcQXKHsd7FJSQ1R3NFLeukGKpIaPxZco8zKM1cTkEzxNrFL0hRICQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798668370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZR++Zpde+DZLNw0UOgAkGqDw43exKKoZhkN0SfueDn0=;
	b=ZGhJ1YyKkNMGf1g0TGnFt0vsl8T5ihLDN7sMqwCzYsmZq5LHt94QYAo3KBXcL7pznHRa
	 yFDa4p7RnECyAupIuHPW/KtC9FEzgzYjpF5d03z+7NjFTasNGk7ks3V87IIvwmUbhPjR6
	 uKwGDk1X0eYn1Jo3Zkzl1c9yL02MLL9SsAj4tbX3z+uSrbO9ehboPhDQwb8oP7DkwhBHC
	 K9rh2/f8YA32FL89EdpRdreXLjNmS6C+USuU3uRS263o+leF1y6VsV0y/7FKMPqwSL6e+
	 z0Uk02fLosQckKfFNa0P7+IKlucWIRKatBHbZBlJhAjcl5ZTHR49Iy6/IUAzdDxKXNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xnlMD9rB;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B75E1606A684
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 22:06:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B75E1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xnlMD9rB
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5603d476bc8so85718041cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798668368; x=1799273168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZR++Zpde+DZLNw0UOgAkGqDw43exKKoZhkN0SfueDn0=;
        b=xnlMD9rBzolb8AvW9pdk4ojAryCuKqDINeQ91S5T5gPKfDhs/0pyXbmpLV0RZw+tnR
         gmsMVToIr3eeebgqVWw2ed8y03js13zvbdcrqZ+wZ8ONQhDJucHhYpuMeV5dUCpHRtO+
         lPI11DxO9rUSAp0u1J/VqbaWWrLxAwbYztEZErgxs7LaPhlDstIIAAl4y3yPsap7Sst9
         msp8Xyp9E2gjnN+4w9CzjkTrTMpkojgTbT3U52gSAGNL6FBLPC3c89xqIl+5HYwXFra+
         O3RFtr1PYGxDnNFiFF2rm9MwwuQiBKJejcEuqaDh1SpTcB6cyarvwAc/GuAHp5kI84Vw
         o+9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798668368; x=1799273168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZR++Zpde+DZLNw0UOgAkGqDw43exKKoZhkN0SfueDn0=;
        b=mplTVBSLsH3UQIUYyh2PIGMIKVJrrhcY9bUft8QHAq3vINjgvRoSkRo9b75CmWiMGF
         vy0OGqI72bTzoNb4a6YaMdpPqCiWjaWrjF5JZ9OAGDLuJPI6oACK/DkctOh312kiSRLc
         AKKcxa+ooaGwcTq6cXsRwwxwteUTT19w6H7AYFumxa+ZMjHrBNM4eNa/o/IFRVsVRyNu
         nQ4NVxaVuLD+pWM4W0hBDWumGRO+xpGTXgJqfjAOLPoaEh8fmN8KkqtMvMtOZPYQ7dAP
         GHdCZVKq93xk1eFjJ8TvE6Fim7wFtWQXc+X1EEmSCyFoAmmTg4L69csBEjjoy+y/cVGv
         /Dcg==
X-Forwarded-Encrypted: i=1; AL+hErHVI7Vebnu8Zc9RiR7PYEGZZYBHn0irGjIJLkCrkuEhF5yb61JR/j+5RE6Qs2MFtg+guHNBwZYtyp3m2Ws=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiHqc/SStEVM3hy7uhrtSLF9qS0wwXg4WKwQ5JAmymmTk9/+kO
	vNixnqFWuTRSjGZ2zWHps+6VjLSwXu1gDLAJP/3FT/64VSMfhA9Ppg47IXty0H7PLOU+
X-Gm-Gg: AZFdTZc3F5ej4aC4vYvji0LH5YyM+w6mQPCHTCLvPbwZf3ukG8U7p86+ivRhGGHfCBj
	UQjP2AFcyefcItHgaJ8Vr6obL+z8/Sp/M4D8Q5r2WFW8dBz8GdAwSpugP0FzBdjrcvLFPSq9V+9
	ZElalQGl6dpP/mYijHiFMWPCTJIitbyn4qE79YtAOAHCEXq+Q+G56wx/Sy/nNOFiWyp0AZu6nZ9
	VIsF1aIP/+ZnqzD4C0l77xxbDGu05TEZUuwxCuFM+E9B1G0AiXbKgEWRpORlwUDlP/dfJbAwxgo
	ZLFvWZ1hOAwmCAEabu0zgWJdVYYtGqUfrB7YGpsYYVjyJROhr7WXZBdvZjBKLkU5v/a3ShGb5Iz
	47vQAPLKHVSsySrSGwuo3N0Gv96juhOIHlc+4jb7zfFERILpuYbwEo4IuFI3so/uzQ8J+LCUrfn
	gwP7SgzGYY4oBU5WO4DkhEeIauHwzKsw4qMjLjrz4qQ3Lr2kxv2ap2gu/HTz2Bhc97VXNzPNbkr
	SEeSLqYGV3OhYEp4rBtZGtwcHW3N3XnKLx5RzgtTO96jecVMwZNY4L8guxFZt109kiMzhhY7ijL
	w16Gm2o0uYstCp4RSP0wlzZsaZdm5oqnCVhAn7+pVCWtxTZCpZUHzagvYHyAPd7Rd7oyCoG7XLy
	G0pe7uLzSXdP5KPgTl4o=
X-Received: by 2002:a05:6214:29c9:b0:926:a93a:86fd with SMTP id 6a1803df08f44-926a93a8716mr9270046d6.18.1798668368393;
        Wed, 30 Dec 2026 14:06:08 -0800 (PST)
Received: from earl.dab-ling.ts.net ([2601:46:900:b332:47fb:cff4:1d20:4f29])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249900e86esm250485486d6.12.2026.12.30.14.06.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:06:07 -0800 (PST)
From: Burke Cates <burke.cates@gmail.com>
To: hekatombe@gmail.com
Cc: andersson@kernel.org,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: glymur-asus-zenbook-a16: Protect the OOB QUP clocks
Date: Wed, 30 Dec 2026 17:06:04 -0500
Message-ID: <20261230220604.549158-1-burke.cates@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <azVrVMEgNm1nfiE0@d846a13d4d58841d76ad46512da>
References: <20261229225524.52753-1-burke.cates@gmail.com> <azVrVMEgNm1nfiE0@d846a13d4d58841d76ad46512da>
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

On Wed, Dec 30, 2026 at 21:55:10 +0100, Troels Vognbjerg wrote:
> At the very least Asus' Zenbook A14 (ux3407na) needs the same change
> as well.
>
> I applied the same change to ux3407na's dts file.

Thanks for testing! The A14 uses glymur-cob.dtsi and the A16 uses
glymur-sip.dtsi, so this affects both packages. That smells more like
it belongs in glymur.dtsi.

Bjorn, Konrad: unless you'd prefer it per board, I'll move it there
for v2.

Troels, I'll Cc you on v2. A Tested-by there would be very welcome.

Burke

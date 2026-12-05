Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491737;
	b=yh8sjkRmAnReCqN1QhI9V/iXN9hD/VFuFP/40BUKYV3ercBmQIdGF4oJO9obAk7uIMX1
	 7csbC9vzmHDG013waCV/Ca+XGa4KGSRLI7JrSi8rDk54Le8IDYYWFPt4kpq2+7diI0gzr
	 A2nLfTlby72JGTONsF0f0T3k9WuMI1ne6IRKsUu+XPP/Fr6Rc5j4El4M5NkuFxzgL34iq
	 WnvdZeb9vlQC7EvvB1hcau8+1GB14Mioc8pYF6PlgjNutx1WX8D517bXgtLMImmBZrzL1
	 4Cs6vsG2BOKE+mP60oU3RzeDLL8LX/2z5t9JJOC0HAoLXiMshh+TXxLOPwv0W+h4f6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491737;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=JORpgXfWTWv8+U2/OK2zbt/Buvg79K4WJ6KzLY5wFG8uS2uYcthmHm/2WN8pHyRRlvpn
	 OpUIQ786EUVaTgKUXXC1jh3yjM7QT0rEpfFJZGhIoYI/YyCb26UbXW2wz7EJ2AnJyNF7w
	 k/+A6+DBcUV3ncX079Od604NdjQYAI9WZIs9ZfwfxCxy8URGbBVOeDobl78u5UBskKXfh
	 8FhbDJo49IVSvMYCGtK6TANoUUh/jQAzH9cb98S4QSyd9oj8BJA3AAyq1h4becVdR5pPb
	 lDhzqGCqrSgOkrKw+CQbanDh4VmYvSlcVsI+XV0rkoHifjRUIUsWDJXpbi1OO22tb/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LnYEkIqw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703C4606A31F;
	Sat,  5 Dec 2026 17:28:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LnYEkIqw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB1AE1F00936;
	Sat,  5 Dec 2026 17:28:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796491737;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LnYEkIqw+IY+tA0Un9r65rqB+800bnJUc9lr3Wt9igVdjN1ekUhqEg1zfhkvmKNEf
	 1Y6frmukT6x1L2uvTT16Xte29AecKx6ZAgB5H6QcNoVnCuhu+HpJcH7kGN6cl5f/1U
	 mmmW2W8To0VY+Fp1wjIsx4utBo0zAU/K3xMiIGTIszyNdbW8F08Bxc9lJhrePSxzxT
	 59ouQ1hj9s1n2nzfAhkEJ0OvAW213NgioMHZyQarKwZ/TUtrcpRdUXbNOLmIKeY6Di
	 7YupZy4B9K0kVlvHcTJvxs1JKeyfZZILYsH56hxUGfsUfnZisQSDg5qUOg91pny0S+
	 W0Dk18DSujPtQ==
From: netdev-bot+sinfo@kernel.org
To: Ho Jie Feng <hjf3108@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Felix Fietkau <nbd@nbd.name>,
 Lorenzo Bianconi <lorenzo@kernel.org>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 Gleb Pesin <dormancygrace@gmail.com>
Subject: Re: [PATCH net-next 00/13] net: ethernet: mtk_eth_soc: add support
 for RT3883 and related SoCs
Date: Sat, 05 Dec 2026 17:28:55 +0000
Message-ID: <179649173545.3305.17875935913926139200@kernel.org>
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.

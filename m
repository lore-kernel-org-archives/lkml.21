Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.11.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797483307;
	b=sIYVnVtMvWufeGxthfk0N0NO9R5r2GovkXuCL8d3NdCdEOjD+p2hwNjowh9ehzUgpl3v
	 fyeKVq9mezHFrsQCMeAqkO7VbDcs1ZEobfFC3uXFGGUPSSZ8zVbAAvsmtzTvJ+QlNnUPa
	 MLYmvjpmWddCH8UPB6/EkOezmxXx4Zf83uG0beHGE75Iris2342sy+2XZucHx0t9eiUpX
	 PuLrbd/Qd+qZOwDhIf6CYeNpmMIp2DxF2QUXP74+HkaGDoiwEvbeOWK1vWgqKAr5agVlH
	 ACgiHCi5+NXtziqz34b+pteCZ/Z490svVqNzqVNJwQAznJdcZYPgvmELOYa8SihXFnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483307;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:X-Mailer:From:
	 To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:
	 Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=iQzmeqpNb/ZwCw5m1zJWdDpduhtFGHOr2Lpn1pTf3dM=;
	b=5MhbMeFnTXlt0FrjHJNIDfjzPF4NWXNY2z0DZkTUZQfIMVrVEMceGilCP+sz+YcgbhQK
	 Dibd9fEI0EnshKVEU7uIMs/HnCevWR9iKaXy+uuJ+me3dOJVGTdDCCZpOl2nleOblYgDi
	 iHQ+/k795AQVCSoyOBCgnQQ0KNnHb6El4bqhV1Og4qSpiE6uFOkL5+1l7CNoq1xHTUezH
	 MyomKqB5HeWIxnEDl1CFyx/uEjCnXTwJv2T3NU1BBLkpwRn4bPN3y2gvtu9NFudlgRdNo
	 FZDy7aJjvc8ruCkKuRJsserUh5DC9F7fItyRESanYMmhg7nrM8eKtCHzqp1R78kFp1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asailor.org;
	spf=pass smtp.mailfrom=rsend.asailor.org;
	dkim=pass header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=VTr6Tg1G;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=iqqWwN40;
	arc=none smtp.remote-ip=54.240.11.136
Received: from a11-136.smtp-out.amazonses.com (a11-136.smtp-out.amazonses.com [54.240.11.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A1CD606A327;
	Thu, 17 Dec 2026 04:55:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A1CD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asailor.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.asailor.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=VTr6Tg1G;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=iqqWwN40
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=asailor.org; t=1797483306;
	h=In-Reply-To:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=6eMSGpEqWBSlwUYJRIMvYNEGeAr5o1FCwPHx+t18mzU=;
	b=VTr6Tg1GnKWTw4VEQudljwAvPDnvBDPk+6twzjdn49cQjuKVl+4GHwuGrMFs4RZP
	g65lCM8ui7xxdMyVdrCb3KG+POQeY3wfKUZh/R7IinujWZ+TBT5h68N5ifA6wax/dXm
	casF/TGvgTWG3ftyLIskLXor3IOkFuk1iNSj+crg=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797483306;
	h=In-Reply-To:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=6eMSGpEqWBSlwUYJRIMvYNEGeAr5o1FCwPHx+t18mzU=;
	b=iqqWwN40he5QdJZtZYiumaT9K3AtQnrEHzqmmjrd4WC8WFRKnnfDgR/ONTBOStOk
	ALfhPkYlkBnfvmTlfzQavG73smSvZN53IMTP170FYzaHkP+vV9e6QPG0aJ9ExHjqeXJ
	LY1HFWlpl+8DIfwXf0tWaHIDCuRnbVGmN6j7GXLc=
In-Reply-To: <20261216-unusual-revisit-2c76647bf789@spud>
X-Mailer: git-send-email 2.56.1.windows.2
From: Arthur Saylor <me@asailor.org>
To: Conor Dooley <conor@kernel.org>
Cc: heiko@sntech.de, devicetree@vger.kernel.org, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, shawn.lin@rock-chips.com, 
	linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: vendor-prefixes: Add NLnet
Message-ID: <010001a2825a9be3-8760b29f-adc1-418d-9ef7-7b4785cb38da-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Thu, 17 Dec 2026 04:55:05 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.us-east-1.LKYkO4ZnB31t8r5ASdUG7Zg3F9nIEylx41jWc2Re+v/QBeJiSm7F3/e6kqYa6Ul5ejXiiAZ81bUeCtknawiOZTTYNcGuEhETSFTno5F/zTJJf7kEwyh8JT+/vx8TsOaDjcJM7viQJj4qENHW/YFLo1MHj0r8FWmihWuKqqenh0Q=:1.us-east-1.bUdgMqWxfG2SVsrQjgiKGviqCgupN9bd/NLnQooLs3w=:AmazonSES
X-SES-Outgoing: 2026.12.17-54.240.11.136

On Wed, Dec 16, 2026 at 07:05:01PM +0000, Conor Dooley wrote:
> Where does "NLnet" come from?

Hi Conor,

I took "NLnet" from the board's=
 existing firmware sources. The 2023
XiGuaPi V3 announcement [1] describes =
it as a DIY board and links to
the 6ang996/lede repository. The post is in =
Chinese, but the device
definition [2] lists the vendor and model =
separately:

    DEVICE_VENDOR :=3D NLnet
    DEVICE_MODEL :=3D XiGuaPi

The V3 DTS sets the model to "NLnet XiGuaPi Board V3" [3] and includes
rk3568-xgp.dts, which already uses "nlnet,xgp" [4]. Both iStoreOS [5]
and ImmortalWrt [6] also use "NLnet" for this board.

I couldn't verify a connection between this board and the company
you mentioned.

Thanks,
Arthur

[1] https://www.right.com.=
cn/forum/thread-8302811-1-1.html
[2] https://github.=
com/6ang996/lede/blob/b129f730b500f18ef590efc26e92b96cb2961edc/target/linux=
/rockchip/image/armv8.mk#L83-L96
[3] https://github.=
com/6ang996/lede/blob/b129f730b500f18ef590efc26e92b96cb2961edc/target/linux=
/rockchip/files/arch/arm64/boot/dts/rockchip/rk3568-xgp-v3.dts#L5-L11
[4] https://github.com/6ang996/lede/blob/b129f730b500f18ef590efc26e92b96cb2=
961edc/target/linux/rockchip/files/arch/arm64/boot/dts/rockchip/rk3568-xgp.=
dts#L8-L9
[5] https://github.com/istoreos/istoreos/blob/9ffafdf989aeedbd96e=
e220a59c323bd66a452e3/target/linux/rockchip/dts/rk3568/rk3568-xgp-v3.=
dts#L11
[6] https://github.com/immortalwrt/immortalwrt/blob/edf9154f6d2436d=
a3af2d66606044c3ed8401639/target/linux/rockchip/image/armv8.mk#L296-L302

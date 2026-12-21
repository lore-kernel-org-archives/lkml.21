Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844555;
	b=ugsahnnREJr5g6FSdfyVpM250P3tKP5eiIlTTIekANTTmN23gW70htL3BaYKsns+c4VC
	 Bva03e9apzS8WUCdOpnYbjtRtUWm5wyXjIW7iUQuWbsi4etp5heT29EIfg9M5ryotqlgs
	 18ngmIADXcYLAZaWzhiHRWrGFcWRdH+r2OUkktDmUQnNlw2tBfI9LEAMk8gjA3xB/sc92
	 TPD7DbYpJi2w3h+mTdzigefOFHbYX7dtrXbota6qGmi8btyeLpZ/Ffe3MSR7VXegW8U0E
	 eZrSeuKOP54djVwE/iFlnB7iDNY+DR+eDSi30M6erhuSMeFthmH3xlMZQN9YIdWx54A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q9haNP3VDd1MwdtjEk7EvPtIJdBuItsOe1ARZzBl0ww=;
	b=X+JRPC4+xXK2Ljl+4Bn/I3gJmgCnbgBDk+O8v+zcAnOjWVVtjLXq6V/L7xfhVqnmHSXG
	 t3OIbOaTbjdj2XEIhc+UBglVd5+PEZNyD2MPxV0C2Ai+hhKAiGxx60/Zjt7e4nVFZ++Xr
	 EAwsK9QnfvEvtRcBx7M5GaU2ilZBw/+hC6cfzBeErvjwusvBbvDNV8qHz9R9VLIq3EbTd
	 p/nRAo4urw0TFxUCak2mDVrDTUcDP3wHxnPPN/r/FDl2m2nsd0+sFmd/zSZdOupZsHoQy
	 ga+IuNkDuMcFvrQnNuFW7DHoxIYS6d6FXhe+EjpQ78URagFntOJqkHFhlJRfcF6DbAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0gs7A/Ly";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A9B560A3836
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A9B560A3836
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0gs7A/Ly
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efa69d4cc1so729453f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:15:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844553; x=1798449353; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q9haNP3VDd1MwdtjEk7EvPtIJdBuItsOe1ARZzBl0ww=;
        b=0gs7A/Ly93j2uPfHR/xIw4xQLSpoGNWNyFSjofKiyTs+3UXa7zbsz0e2MoyTKUhG+O
         ngywijyX6XnPcimSbxJwgEauKjp+TdL4STiVbIjGCN9RtwC50Zqkgfe7zMeUcJf5r67u
         Ptcz1+GBJHsAEUNAWupLGd+qQZjhdoboYITwQhoci+qpQa40xtfU6qYBBCJ2trfNTv1B
         xsSuX9nYOxIKZ/LT4Trdbf+VV112cb3wUq0m497M6tSSJxBAJ9wqT1LKcyNCN7Gqzd8U
         OfBAn56iEqyWimcE/O+Ow9RE7rW2MHUAYNKcZxTg7DSi71gPSHk+sLRzoTtTAZa2Mxxp
         RWUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844553; x=1798449353;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q9haNP3VDd1MwdtjEk7EvPtIJdBuItsOe1ARZzBl0ww=;
        b=bVMoWMv1CnDZsUI0lIUzPUP6bDin6DzJbU3CrF0vTyeSrVldKFt0MG3p7xu4E0ER/Z
         PXgw4CeaDe+LMrj/rEvz0QkIMKehkUErITHg5J86ze79bQReKXPEEQWUr8gT95UhQIsG
         sWb4VsL+sD3sM4GZ65HdCKGwyFjk0GGTg2QCxJW7xYtczNAfRkh/jgv/wUItlcgxxCk4
         D7tGMcVPLpISQ+Ed29w+9aIYGSAhAflvMyy7goRKrokpRHdiJVRyJiErGgh7II/6XdFu
         zrXNsVSAntatguW5MMfXFjSCUXUKVDepS+dkYuWBXimE9V7xw+3MVdD9b8nBqYDEMwz5
         GWWA==
X-Gm-Message-State: AB4q+uFJL0GNs9TA3ihq7rr0b9nZQPzaOZW3FRbZTFwxlf8wAVTw56u1
	FWplWc7zLIDH1CJjEigW5bZnHU1j/aeWfBrg6EVra6JJ97I97vf4VzO3qb+M93qO
X-Gm-Gg: AZFdTZeAnov4sk7CjOomGfGMO2WkSnLjBP5p4xw6NpbWyhqHGDbrSlZonP2zhCh2X+F
	jRaIptbcpiZmXGXHeQLiE5ObhogjC5s4Vj5J6p0g0qhhKbbANZOQaazUEQbxTrtiS0IdwB0j4Jv
	QagFCXbIYHui23+2rLQk2Byp8t6jyuzAIyic0k2oloemtzHEP6wqtPP7UKr6z98sgsswKrNW9J2
	iVE3kmkkrQrZkpplV02eqFh/wwTR3S3fFrSLfUH09rtlLnvHuLyH3ohHnXoFcx3x4rKWlf+Jrqd
	7INN1bqe1m4JmYKQx3/k9vSsWmYM2MP9YXffENJtylivAHTti4O/gUb5IohEX4rtk5JioHPrLSB
	aIoWeU6HTGcQrBKqZHw1kMyOkGQYDsz5WkT6fAVobU1mJlwN/Jh2WzVI8Q1ze9jnxIp4K9C7A8h
	Ma8tIHBEagoP66CyzYYRx+J8S1VqsT9V8fvPFs+apIorX8jq1aKwets+5SXWTCG+ybS+rTmrdzx
	gz+8LjbVLdpDb0rRjSI15AIetjbpoQYsehoQ/ZPHygB8NdtqiG8FBbtzQ0OzmAoEIOaMjpAMNwn
	BGIncAw0bkUQ9p4fgqTOHNKoEYx/yT3WK02WfNJZhaQbUYEWEwEmyb4KBm6LpTu853qnUcYZGkC
	5kJIMSt1QID4+/HolG5qN9jGNU15aWaovKGiIvN1Thg==
X-Received: by 2002:a05:6000:1ccf:b0:4e8:eba7:5058 with SMTP id ffacd0b85a97d-4ee522165d2mr11533443f8f.9.1797844553513;
        Mon, 21 Dec 2026 01:15:53 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm7793469f8f.25.2026.12.21.01.15.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:53 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v10 04/05] dt-bindings: iommu: rockchip: Add the rockchip,rk3568-npu-iommu compatible
Date: Mon, 21 Dec 2026 10:15:48 +0100
Message-Id: <20261221091549.17221-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091549.17221-1-midgy971@gmail.com>
References: <20261221091549.17221-1-midgy971@gmail.com>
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

The NPU's MMU is not the same revision as the other RK356x MMUs: per
Jonas Karlman and Chaoyi Chen (Rockchip), only the NPU and ISP MMUs are
an earlier (v1.0) revision whose page walkers fetch the DTE/PT through
a 32-bit bus; the v2 MMUs (VOP, VPU, ...) behind the generic
rockchip,rk3568-iommu compatible support 40-bit DTE/PT addresses and
work fine above 4 GiB (verified with Fluster on an 8 GiB RK3568).

So give the NPU MMU its own compatible, rockchip,rk3568-npu-iommu, and
add it to the rockchip,iommu binding.  Leave rockchip,rk3568-iommu
untouched: RK3576/RK3588 DT nodes list it as a fallback compatible and
must keep the plain v2 behavior.  (The ISP MMU has the same limitation
and can use the new compatible when its DT node is added.)

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
index 6ce41d11f..2c275d59d 100644
--- a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
@@ -23,6 +23,9 @@ properties:
       - enum:
           - rockchip,iommu
           - rockchip,rk3568-iommu
+          # NPU/ISP MMUs are an earlier revision whose page walkers fetch
+          # DTE/PT through a 32-bit bus (see rk3568-npu-iommu in the driver)
+          - rockchip,rk3568-npu-iommu
       - items:
           - enum:
               - rockchip,rk3576-iommu
-- 
2.39.5


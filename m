Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796555837;
	b=w8aVEO0h6K4w6pkY7W2kLFPSFHmiU1vpCM/eXnz3JUgkphLgIAhcDBQ/OFUzVKuwbqPR
	 p78wOTvlFZpYNEhjdkD6ssX4Vbuu+y3CX3rrr0ofodewKxVRkitavVyEAQ4iJVUBNeYOy
	 crUOJ/+/X7oAxN9Ymv+lc8zzb3tcWNuFuHzHeuBB+75NJCwKpOY1bx7M46LAfOa1kOZpc
	 7D6UHqEKGULv9SzHRAf4uR3u82ELitC7sv54kI1EdkmWnnmFAO3ZodCYhxZZhDJp10Vg5
	 Uhb9K4MTDExMZQ9Jj5eZuL+f+2ERZH5hFs9g5/KsFN2EsaxoBQ1JUb2TsDqblzPK6Xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555837;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hLkxJsP+YBA8lD3/0pV+dBzFl6aGVfi4KB6rTgw1YLg=;
	b=fdVLRaTWKMiqtiD8lMNqBDgQTwX7peaNHXkjihICm/RZw40KV4YdGOOTRH/OXYGmlRw1
	 vjR0Hj+F4AXYqmwoP0Enywh76vvWPVpQ0z/BUK3JxFgqcuMeNTkWYgbk464hR+89aa2wW
	 nEFq3/3Zg2OSHy3dKspCQu/+rWHwR34PSOZnYYZhWTgm6XQ6c8WlxaoebHhjx5jbmm3d7
	 SwgveloPNULzHtzPr633rhluX4pEKSiA9RcGkkqtjCa8UoWKtQZLMhSjPvW3vuV2N9Mui
	 g4ApIMxSI0wJ1+tnbIZN4JXmIQHFCTSATYYqbDijzl3DHW9n/V8fCBh//oMfojrdskQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GuTDLPjc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76AD8606A32F;
	Sun,  6 Dec 2026 11:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GuTDLPjc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796555837;
	b=aMCVsDosTAfmjYl9feQp9sw9mX/pDl+L3h366S87cICxHYZJFYf7y9y8VUh2AhitNQgw
	 A8vPT5kHUT/ezwYFyKEpzR0dlslsQM+qd6nkuoTboL1siyXvmmizSs8Wv+htmWoqeVwUW
	 5dEd3lDspG5sZJ/T9F0ganWj1ulIshAayx7zdrPfN/ClHhGICgM7JBVqvTt/cQ6KzVBWw
	 HPLqh8usIdN85kB4ivRl60QjjUmw5wetpLfSQJAQWATUuMo36N+ZcQDUx2N6ogwCoeq9M
	 w7x7AiS6Kt1p6jYQEEvHs9Hf5lQqM1c22u7ni+3DSDNOW6d6/tH2B653bucPAkQ8VNg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796555837;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hLkxJsP+YBA8lD3/0pV+dBzFl6aGVfi4KB6rTgw1YLg=;
	b=pxRrJpRIJfS5uom0y7y5yRv7MmtBqhl6KLgVf+JpJhfpKGbvt5PmFZJdtviqrKwUz3MN
	 k/STAvTxuadxznJed4E9q0RVJ6tE6s9uwK/qh0E6cHKaA8hmrhAEL9aTlyCeCvZRZ4IJV
	 Z+4L2IWhdWZKYBsF2EEI38HPw58rDrkr60kHqwCFmkTyl6Yy9rV9QWfxgeRQ6hNxHKQFU
	 xCQPOkGBkPC4nskUBpwosF8lBGkBmGe/8X2qOBeED6MVZrc6fVi4U02qFXr6IlUgCE6PB
	 iIYVWwtplaFdl/lKzSDNO/JLm+WEoGPQZHI8d5U3uw4VrSm6Kg7C1jJFSi290WDQiQw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 85E521F0093B;
	Sun,  6 Dec 2026 11:17:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796555837;
	bh=hLkxJsP+YBA8lD3/0pV+dBzFl6aGVfi4KB6rTgw1YLg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GuTDLPjcSkirelxxrzLC3vYm7QZ3tChLG4ngwbwptMQZFUSkBYnFpLQfO7T5fx/AT
	 OMEAJ2lvWdFHMHyylOo1vnjwKH38BnU12GWXtQtGFkF5vJGWyPEsNp0ZyXQ2tA9Ufo
	 C3JQ5oIfu/bpF8VgPxGrCejGZqRecS4FMQPk2A30iZ6kZlyKg0IL8uD6QUj62LLEm8
	 apUofFHTWgyQXBUhxmy8kT/3q1y84YbgAAxXGOyVPDWlIm7xNg3HJhiSm591jh9wFa
	 eTkSyYyzp3CaNsI6RAQdg1RtSK7bHv0PhuhQYN4tXzxXrWmRx/3OKlhUnMqezMlrfB
	 pbRY4hpikl7Gg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0D3D95073C;
	Sun,  6 Dec 2026 11:17:16 +0000 (UTC)
From: Chiyuki Akatsuki via B4 Relay <devnull+thesnowfield.sakurapi.org@kernel.org>
Date: Sun, 06 Dec 2026 19:17:10 +0800
Subject: [PATCH 1/3] dt-bindings: display: rockchip-vop: Add RK3308 support
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-b4-rk3308-vop-v1-1-f686c327e0e7@sakurapi.org>
References: <20261206-b4-rk3308-vop-v1-0-f686c327e0e7@sakurapi.org>
In-Reply-To: <20261206-b4-rk3308-vop-v1-0-f686c327e0e7@sakurapi.org>
To: Sandy Huang <hjc@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>
Cc: Yuanpai Zhang <ssp97@sakurapi.org>, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Chiyuki Akatsuki <thesnowfield@sakurapi.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=963;
 i=thesnowfield@sakurapi.org; h=from:subject:message-id;
 bh=cerGCLWAHc39JlEjpTeWtvOWM+ZlAU6EnpyT/Itq3IY=;
 b=owEBbQKS/ZANAwAKAf0QWRfOSKdCAcsmYgBrFUQ3Td2/RtfKO2lgtGRI7ZHAQuWh8SSiJ3JLR
 as4JQd6VqmJAjMEAAEKAB0WIQTMQFercuRbcSOsU3v9EFkXzkinQgUCaxVENwAKCRD9EFkXzkin
 Qi15D/9T4oJDirGEIeWCEsixG5lycFY2U7MQ+M53Qz0ydygH5BVQntEEMMIfTrA0u2glR5MkvpU
 AvgZhoUtIVw4epMmX1gEQtXlUrqNKPUj73chFkk78eudOyHDeuxSvShUKBVrnYWYidaow4R4f+p
 NmpIpie8SwEfftLip7xi3Jf4n+pi7EsX9Uvk6IFmKNEaRcizwbivV8z2jEVoVQqDqSB4VHk4Qza
 wDAB9X691FpD2hn5NuERoTkhuE4QbeFgzxvUSYRLECXHwu3s6Ce/ejUSdlDQOZx+dbdUOy9mtqT
 4DARFPNIeDAO050GJ2qYn7UdVrqM4FxZzlvew65XhNaY788QLkTd9XHZVOxTdWNlSVzImDMSsPN
 UKOXpOzDTQJHaN2MeuvAOIPDCLhcNPsY31HJijc1A7Yr4bj6Va/l94TFuohklpu3d6h7WQCIEzh
 sWbpASxWgJJsrvPwZJceqqKWvf97PLlB9qAIsuYp9Rkf+19vVx1QrmKAkL+Isys4PKGg7A6Vj0Q
 LOoo3kl3Ka/kHXnycjd1Ruv7G01vlI2RlIYXH9OU6S2f5emHuPPJUObsnXYZA96YueCT9OGFrrN
 ybgQ3K6GVmYtsLbIQvYoV8Yu65aGH0dQpLyabjeku7od9gE3wxnq3c6nT08YjYMTt1IZJ1usyHH
 aJGK/qaC1agANaw==
X-Developer-Key: i=thesnowfield@sakurapi.org; a=openpgp;
 fpr=CC4057AB72E45B7123AC537BFD105917CE48A742
X-Endpoint-Received: by B4 Relay for thesnowfield@sakurapi.org/default with
 auth_id=1762
X-Original-From: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
Reply-To: thesnowfield@sakurapi.org
Content-Transfer-Encoding: 7bit

From: Chiyuki Akatsuki <thesnowfield@sakurapi.org>

Add the compatible string for the Rockchip RK3308 Video Output
Processor (VOP).

Co-developed-by: Yuanpai Zhang <ssp97@sakurapi.org>
Signed-off-by: Yuanpai Zhang <ssp97@sakurapi.org>
Signed-off-by: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
---
 Documentation/devicetree/bindings/display/rockchip/rockchip-vop.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop.yaml
index fdf4b1109..5dab85fc8 100644
--- a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop.yaml
+++ b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop.yaml
@@ -26,6 +26,7 @@ properties:
       - rockchip,rk3188-vop
       - rockchip,rk3228-vop
       - rockchip,rk3288-vop
+      - rockchip,rk3308-vop
       - rockchip,rk3328-vop
       - rockchip,rk3366-vop
       - rockchip,rk3368-vop

-- 
2.47.3



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369861;
	b=Oy9k3Rxyw4sTNcGzg0trOxiQjhXgNCJPeYJrPK+ckYMy3AnYN0MDpixCLJjlH109jwgS
	 bTCEV8EVuJ+2MN2RwAfH+JUdcUZdtk8nwMx5qkjwVIXU6eoE5EYaE9m9CUIQwMAfpWFBz
	 dWHQ/aUWpOCqIga3qVip0jDmSPPszLNjNGKXklNncj8ArCQw/T+6bv0h8BT26vHFzCFPQ
	 Zpvjn3HqgHIOA+D2+MxmqyCfpugmKQPB5D3Ep2BG6PUVgGi8lIUNoGdMMSw+XA3lXtQl5
	 sobtNlb4py0vcDT7mkmg58G2s9s4dMDnnHyKpsd1ku3zwnvZKnOVsFKdqkJXE6FKPWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369861;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:
	 References;
	bh=wlEHX+LdpREKx4sqiU/NB5alosOZD9a9+3n3/iLRvGQ=;
	b=qSMW7kV1i9uJBz3wzbfECpN34f5AM2NdOUCB7icLa1HHEcEDqTfnP6Idxd0JYd+Y4FBx
	 MLCJc+usEBQckOWDSZgdvXWJZYvvCzJJoRclCWyWc1ZuZVGPpUtQs7yZXQIQ8MbctMKxW
	 yVcAAQ/TT7MjsQwpooNyPVPiaMifBPAgdgJ3uLFAlfXJUByitjOQVxuspr6wPx/nbCiSn
	 ly/yOp4Mok9digcQhvDOVpDFk4F1UwHt0tQDuHcwG8mSELXXmLDxdHfF8PrOSDx6nuTKU
	 CmhWO7Xs88JNyp+Hlwp3WJ0ZBlSfqJn1y+IxpAf3/5CchRmgaxnDnpVb91YdnHGrJAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="z3/NXY/a";
	arc=none smtp.remote-ip=203.205.221.153
Received: from out203-205-221-153.mail.qq.com (out203-205-221-153.mail.qq.com [203.205.221.153])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5461606A332;
	Fri,  4 Dec 2026 07:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5461606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=z3/NXY/a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796369851; bh=wlEHX+LdpREKx4sqiU/NB5alosOZD9a9+3n3/iLRvGQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=z3/NXY/ar5TOJuJYWQouLPl7IQfDCxn6fRcvwS5RdhFB4SqJrdXbB5Yw/aL9hftCk
	 4363ZSQonziiZK+UUBnxYkH+dAdofxfMyTvk5pa6lNmQCWFSYVQqrJz4B88DXHaw6c
	 RSQlbFZQZUDiyeRgQSTnhM01/7XIpbCj66rAV6tA=
Received: from 1.0.0.127.in-addr.arpa ([113.70.96.231])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 959BD491; Fri, 04 Dec 2026 15:37:25 +0800
X-QQ-mid: xmsmtpt1796369846tvccdadi0
Message-ID: <tencent_24E2E7771214F73657B404816A24822DDE08@qq.com>
X-QQ-XMAILINFO: NcJw5CIirWgGWlhFSP5u2SuvjSiKGZwLL27tgqLUMFi5cVEg5fJfNyRCm4oDwr
	 77AKqdSjTGC+5ngMWTaVKNQHHLscrWEID6osF/j/xcXFz59x1g245JKUOq4ldJJKAiSu98ZyldBY
	 4TJdskp7NpvmOGtcpqBMja4lE9XoEXK3+aK+tqs6iQvf9KaAJZ3YFtP8/Qtbwn4Lfq8li2uGeLog
	 AxAAd9QFHNIqrQMHMAnZzw/UbRYUQBPw288Lieq8MfQ++jC9FfgI8g93FYZo46s9MbXa1/v/YFYf
	 iz9YAcfZCuYHlC6mOemQN3ckjU6JGQVg7SWRQFVXgSZodC82PdHgXmgXwq9H+OiYAEbZgNKWl6nv
	 3HWoqB0p4z/XBhIqF1N9NvbQjTnJnBSkLwleBDLiXXK+gtOfxNjt2e3tVIdQpQttiZdtNWop1VDI
	 sRwGHPhFUFohulZkD9NyyMOBrXmrlCI1uwoPrUFrqLwG2QOiYzU8Eborkvtp6yK8jCyaEdEk1NPA
	 gk5NMV/6qukxWQZKKczBHzGNjqpz181FZ7dwz0rr0YuNMEQhGPw85lw0URWiccK9lFsYgD/Ai2R+
	 3eN8Yz17aH7kjgdUQhWW58Q3djgI5qqXnYCKHDe1IYjABFUfHO9Cys7me1dJIbZ1jzCnKMxL/6Xv
	 HKBBE+DVkMSffhT7lU+gOcQR8m8qhAXafwAJAGXrFAPQCmuPdJtof7dZXWSgn5RKudaNA8YWbJoa
	 Gx5QMJygqaP/IvqaFUCKZkIzqIx2TbfTeqTY9k89Oc+GWNeD9DI6kjykRSymtGSFds5fQH7tXuZH
	 9R59NIYnc+kbIFrziUhVbN4jyZ3N0qpM5QpEPWumBbk2ern2xPqttA260IEITgIPWBa2DqH7ysjL
	 F2d2CUjljaguMEGs8lNPrmTZzB7C+RxoTA7cV9TYtfVc77nV1QwBlWFFB3Gp25hVnFopTb7HzBlS
	 kT8EkBXxdnlnzmSOxh/lzFTU5MvZ8V/DZHiNTt/oZrs+grkJI3YNawd09OKBbEpMLhIqDCCVZOQ1
	 oMU5jqTSGHpb+JI0ztv4i0hR3lknQ=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: sthho law <17236081@qq.com>
To: 17236081@qq.com
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Richard Acayan <mailingradian@gmail.com>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: input: touchscreen: st,stmfts: add st,fts
Date: Fri, 04 Dec 2026 15:35:55 +0800
X-OQ-MSGID: <1796369755.32249.1@17236081.qq.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
In-Reply-To: <1796369755.32249.0@17236081.qq.com>
References: <1796369755.32249.0@17236081.qq.com>

The STMicroelectronics FingerTip controllers exist in two firmware
generations.  Panels running the FTM4 firmware report "st,stmfts",
panels running the FTM5 firmware report "st,fts" and answer a different
command set.  The wiring, the supplies and the interrupt are the same,
so both generations belong in this binding.

Allow "st,fts" next to "st,stmfts".

Signed-off-by: sthho law <17236081@qq.com>
---
 .../devicetree/bindings/input/touchscreen/st,stmfts.yaml  | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/input/touchscreen/st,stmfts.yaml b/Documentation/devicetree/bindings/input/touchscreen/st,stmfts.yaml
index 64c4f24..c0fd879 100644
--- a/Documentation/devicetree/bindings/input/touchscreen/st,stmfts.yaml
+++ b/Documentation/devicetree/bindings/input/touchscreen/st,stmfts.yaml
@@ -19,7 +19,13 @@ allOf:
 
 properties:
   compatible:
-    const: st,stmfts
+    enum:
+      - st,stmfts
+      - st,fts
+    description: |
+      Panels running the FTM4 firmware use "st,stmfts", panels running the
+      FTM5 firmware use "st,fts".  Both are FingerTip controllers with the
+      same wiring.
 
   reg:
     maxItems: 1


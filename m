Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526357;
	b=f1hcC+16X7o7tDEgMBcYSlkedyYChFYd3qtp7p+yqoXved5DrbCDOUl7Z794vT/6ouxc
	 0MNLnhDBBFJDSYMZp4QMEtkMALelsDClfdt1hQJxATbhjRBuIdUYXqRrb3AjMaLco+SOO
	 o+hUd0nfoFRL0f8vTTOeRcDG++7XQFofteud7KJrNYNij4JoboG8RuNUyStwxR4zOOr1z
	 mnp8RWIXvLpcnORq+SUHEODMlb06Qxz9RFMNqfXzxPQ9PngdG+P6K8f4f7PaXRH4/42kb
	 cAPY/yaioioXYDAtztlrR+B1Xx+nK8i+G2Ai0W3RFwKOw2Hd0QKV4ddsRdkyycsjFyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PEgJlFWyecu6VRgOQXW0AQ+3hubcTKFQXn3JliSRXv8=;
	b=HtqGm9qJsOhB3UQeSksqoDzQrZPmoYYrh4ocvUK93QsJ73E3LK6+YTrZN478+8kySHcq
	 jtUwQYFjxLGFzQ8Z7AQa6z/kUgWSpdIVy5iCkxdhX3INiY5/JFj72I2428OQb33jhcHij
	 BtyS7nXYDCooYexW/esy3lbFFgWnmI/k6y9bK5QeUMBIQFCRH+O427i/ufC+jhDp9FpqE
	 OcUdWdaWl3VltqUAY8d8XauZGS1lqcWrIgTfz8vDy6t3UTu5s6wEGB2bR7APwsFnv8UWp
	 VELom2VI+iBBAWqdHgITV4ngYQfknFlTx4A4JIpY2g6rvX6//BpI55yHN09hYlzcAiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=obTpj1JV;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88BAB606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88BAB606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=obTpj1JV
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso730024c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797526356; x=1798131156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PEgJlFWyecu6VRgOQXW0AQ+3hubcTKFQXn3JliSRXv8=;
        b=obTpj1JVsmKLSeOw7XaRXJz/elyYlASFXKjqe7ylQFigM+TSZy3VtAvj6sY04eqg3E
         1Ap0zZtyk1fGTPS/YQ/k1KuAZ3k2gRwpx97/kslcJTqYAerlkSaQCKl2jHEWX8NpFBUE
         e+AsLKpa9ztPGQzBLHBTQJ8ALuNp646tt2q25a0iME4jsrkp87hJGc5WhRdxDFYAEB3Q
         Oy+0BJA3YZZY123iM991rL4ErjLfArUWTIGJuTVtpWaZ0E6bQ5gde8GLKUsUfhkFEgt4
         dERD+mCY0BYC8NYh3Cfy1fkr50GWyOn330wziRViNLVCb07TBWPcg3tDw4y01lP03iIn
         0W4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526356; x=1798131156;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PEgJlFWyecu6VRgOQXW0AQ+3hubcTKFQXn3JliSRXv8=;
        b=B7Fjq3FhABGK8jQHhwo3bkUZYhbdRYPZ7eHhtEL6WrdRvqNHFda6ZMjDYXeWtGfjSI
         vkAWWBm7PNP+kWeTGTuvf6oBiq5ssKv7cyoU5emgqCoFRSDAN0RP01Z0sZB69qcvoQi0
         7nGVkJ99Y5PYhp4qx2oJeUpqj7yl03W2YT1WMev6jkWaVsOxQC+2w0hqEp2BcRA3K9YY
         e1fD+Pk0ROdTuwbxAE85zfKpkmlcyGS5Ml2iDQyhQgPAaA5AECTVHXLx1/mCyBHex1/l
         FEuiGcx+21KqpbgTR9D5x6iJhAxt76nte7dZ417QWyiJ0YtF9ng5WR0TTeRUmpRUxu7C
         71+w==
X-Forwarded-Encrypted: i=1; AL+hErFgN9zsym3oyyd86JmyfvdkLvDzLUxhQkz1Hu5cUA7xmO2sIvt2H0MLee6ZL7f8vMprRdUllrWZv5V+bnY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEp+OwTHj52RLg8DkKFzQLclLyK0DNYglZSeDxfv8P9fikix2r8
	zJNDnai7G8lZRblrjZhXyGC5TEgkFgiH9aIZc2d8FdYTcEPZLLpz5593
X-Gm-Gg: AZFdTZfSLAdoEmrFN/WT8BdMXJyUzeh5BG5o1kI4HJHKu3JSqiJsgUHa6frwC+q0zG+
	prMC1zI10Xz3Ja8jHySh6rLrjVULVr5TSdATbZmNZsf8/6D4V3goX9MPpNXC0n5r+/lWIKXIZax
	vue/a1uxWZKe75aBwGromzmdnrwtQVVWvyVHx2i0J49QyQaa/0dWQDo5qjoYEbIcd2h4kis4V9H
	U+TB1C6yeg7XwrDQLlWzGieGhxoAS29fL2BxyiJT8mI5oY0WjqEuSyZKrumnLuo04k5bBAgks3P
	6H5aCtK/GhHMyvQuuYeLufrNbE1ifceGfRXsRMFiIByIOdljPSb3RXsG5uxF25rxcltVj1D4Pav
	p2qjXZuKKJEIRpletOeDycK9WbWfZV6qjgX+e0csgf7QUgFljkcK0mk/qdjRKTW1KqKbTqiQTQk
	n+3Itr/wetqolYDibF6msM/nJOIwhcEe8wIdCXU8RazmOd3BZriAQI0y0HCnK+7V/bbg926mB5p
	Pm6h5Ves1SUR7Pfa1BYOznlJQKA2v1HVH3LC0Ujnz/6wBuKhE9BffIx360beq7jH6i6H0ceamYH
	5ljYll8uJGwzppEBVK24rOcGXgl8xy+Wq4EZOIA9vCdU7UrdFZOQZRmHLB6j6fYnE2IVCsyomhX
	udHkGhRdT9rwvs7hAiR5E
X-Received: by 2002:a05:7300:7b92:b0:382:8358:9e03 with SMTP id 5a478bee46e88-38a725d9be0mr3159413eec.17.1797526356499;
        Thu, 17 Dec 2026 08:52:36 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm22408543eec.10.2026.12.17.08.52.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:52:35 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
	linux-bluetooth@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH v2] dt-bindings: bluetooth: brcm: Add BCM43752
Date: Thu, 17 Dec 2026 16:51:57 +0000
Message-ID: <20261217165157.2284544-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Document the Bluetooth part of the BCM43752, as found in the AP6275S
module. It needs no driver data of its own, so allow it with
brcm,bcm4329-bt as the fallback, like infineon,cyw43439-bt.

This takes over an earlier posting that added the compatible to the
driver and the binding: the review asked for a binding that permits a
fallback instead, which makes the driver change unnecessary.

Link: https://lore.kernel.org/all/20260628095500.29810-2-hugo@whynothugo.nl/
Link: https://lore.kernel.org/all/20260629-cope-hazing-0523f9387b0b@spud/
Cc: Hugo Osvaldo Barrera <hugo@whynothugo.nl>
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
Changes in v2:
- sent on its own, out of the YourLand CodeBook series (Heiko: some
  trees apply a series whole or not at all)
- subject prefix as the file's latest commit; no change to the patch
- Link to v1: https://lore.kernel.org/r/20261216135757.2179563-4-weihong.guan@gmail.com

Sashiko noted on v1 that with brcm,bcm4329-bt as the fallback, the
allOf rule on reset-gpios doesn't reach this compatible; the same holds
for the existing infineon,cyw43439-bt. Tightening that is a separate
change.

The patch was written with the help of an AI coding assistant (Claude);
I reviewed it, ran dt_binding_check on it, and the board runs
Bluetooth with this compatible (on the fallback's driver data).

 .../devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml        | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml b/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml
index 5c44d84591..82890f5fc7 100644
--- a/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml
+++ b/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml
@@ -17,6 +17,7 @@ properties:
     oneOf:
       - items:
           - enum:
+              - brcm,bcm43752-bt
               - infineon,cyw43439-bt
           - const: brcm,bcm4329-bt
       - enum:

base-commit: e3671e6b14eca4a112a8f4ea8bc6e43b31f5131a
-- 
2.47.3


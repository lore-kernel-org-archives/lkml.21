Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945935;
	b=0ii0QYqtEZIJHjdQWd33k853bI8pMbFR1KOO839SD/FMRY3ecDnKN0WpE55uScNYX4vJ
	 UFLvR2RcE+kHl0UNvcxMwWf6+MZAdyRfJMGBbTDLdtWu58+3bnAOMOc/oqGeMcSAFE0H9
	 Vz10bGVpnM90oud2GSyhfQEWCx3/eUjBwnfi1LL8vArjyIMDnDvY+svv6xfELkfqDZXrt
	 gWFqG/6ANH6Q2I+UsG38zvX/l8Kb6RId4qMq+ISO97z8+02H4Bn/PlE26U7WqRdDYUpSx
	 JZR2+/z1PNMzUPLMsM4SNooyBJ1mktnmiWtHvqbiqZ/zeJtEOwiK0HNP42xOxHXkHjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rYXCGryUTDqdkxyw2bGvBXn6WUl0ZVKIgeGQdmY69So=;
	b=2IxSG+tfGwpNdaoqwUhrq0/+kntTK0TCCPW1iDXOe7r53RudbkkDnL+7l2VdnIWT6LR6
	 GJQcGqjbTT8s3P/h4ibt7b4l/0yd9QTq7iRNMnPCTBnILCLxu4magY4XwGLL6VIXARImw
	 1Ihi5AHDQXYsFIJw8E5wYTwRN3gRlVdTqeatFMlH95P/8JfI+DC/b+PXkMLpyw6Afm5Ie
	 v8nMsivKnajCIBM2smNfoGUZei7CAJDEfPP2iQmSzriuWCGaxpNkNE/NuIHKRcEHSSsPr
	 M5/8QSWNNRpqQ4ERfUgJfW9al78t5aYQKZQdXx4nbzAi31uTLA12y60h+ibiNche5YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rf6dV+fT;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 318CE606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 318CE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rf6dV+fT
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso528174b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:25:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797945934; x=1798550734; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rYXCGryUTDqdkxyw2bGvBXn6WUl0ZVKIgeGQdmY69So=;
        b=rf6dV+fTkJTVDPdlxY/WfMaauSVMkYMhC8KSrWWE1Dyw1zhSTwTLKXa/Z9I4q701Tr
         30is40TzWqMhaMIjAVIevYHSCxqUsLPej3DP2RYqoV8p/LptI8TOe3n9CtXVpApYB1nG
         FH7clcE5olqK9YvqElo+GgYDKjQ5z2KESCAhyUvxJs07kH2rEFqWTUONfIdabKcCrNQ+
         06CAeTKTQa0nTKE6uSbAz4htN40x1W+d1uzKztB1JIKlDXe4UWnQioDMAzZDqEJ3Wi2j
         +HfVJZgCKSlPj/qb+RT6Y5tKrSYxMTHAPFYf8M1lBECfeuwDpSlWoChZSaRUywiialS8
         +SrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797945934; x=1798550734;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rYXCGryUTDqdkxyw2bGvBXn6WUl0ZVKIgeGQdmY69So=;
        b=xiQipFKbseOQvMMMw4Wo1GQud3qKykksfiCHw9YUwYg1gE89kCHO5UFtjv8bBbJU28
         ZzqFtApAO6JU4zQ5JntNCNpnXb3Hv0/Hz6S+YKQSm0HtFQN2879tI/LuhUG/RFLKKCVX
         aHFhX9LkVBiT72yXwhoIYchBIfTEGwQwjglwW6at2930bKvXgKI9TQ6xBrxB/464jJmX
         J/u5sur/FC6VOhZwjxe8V49meP1nw2Ql/F8Rp7hlsVr4//oftNgFfslAXzXEq74BxLUH
         Cuz2iVxjuC1f0ni8/dph9UAuhCMFEU6nfFP/+ltfLm5lZj10GNdwlQHPrZ+qTumjMo7m
         FFAw==
X-Forwarded-Encrypted: i=1; AL+hErGnNiOubPo0zzAuGvfXnziObkZlOsaRJPdTa11BOb7XynBZo1JGpl8CQp0hpme3blENj1lZgJobvI10ehQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQT3ME51CtGoCj7HpGtYd/UtdffoDiu4f4wQ+kgOX8yU1jInul
	rgEp4WAcfsBWYVYJBbbBz1A0EgThln6j2vK4aVtrcLAHIpCeNxsY1d8O
X-Gm-Gg: AZFdTZfie3IBVyg/95yxFVTqTKbjBVKTp7+bpmS2a/d2otD8TouqwEp3yCuNNd7GADP
	bo8ospmqfcpt7e+VJw/66HaTIz3CzTho9UYOlnUwg4+496yyhF7Qmku9BPWlTC9gV6asaa8i3TD
	EC0K/ZhffLLdxinzBm6qr68kFHth8u+WYHjbvVNYrfoSw+PpvHui0pameiB6GhxOjCgoNnrVRmj
	xgiuElK8oQ2N2YcpJc2J43sNQDdC5xsZSeQoq1wI9huSLEx1xPYqKtz4Wg5nRxAq2jLvWuazZMv
	BmtE7rdaxGChW4qUzq7UHLtxUxa/wS7OjgXLACbxsbvuTBtyfnmVXRRnsmdQkM4H9lEs1Qwma2+
	Rw5fBXOXguW36OJnbg6IK4SSsP9q8/vN3BJzzpZ3foaaV0ihlo0qBi5qfCMw9LixnlCYF/LWMbl
	1TqWubJoQlwBMR0QqnnCK//cZBSNyq/ypMnXL04fDHf3jPyrAoulbwrS7nQxHD/7zvnmOTK4BBM
	lz6OMCxgZuo5wlYXjdIq1NWMNnxYSY86vCi1aW0z6pn+wLJ9dp8PxT+g0M7BVdABFbbzmZvkeuz
	LJxC9796ThbLJslbUX04057mSzOMXRgoL+Eup22su5tJznVORiXgpCx6sEkNDZ9wvHc468ASCjT
	Div0WI7loWxBMLgoDhN4FHYdb9HYQFPrfgJx3PbKjZv495iaGbAB1iKhcCDDHzGvX42WYRHY5ue
	yR
X-Received: by 2002:a17:90b:3cc4:b0:3ab:afca:1d79 with SMTP id 98e67ed59e1d1-3bbbb43f71bmr2002851a91.21.1797945934356;
        Tue, 22 Dec 2026 05:25:34 -0800 (PST)
Received: from arch.localdomain (ec2-18-166-215-70.ap-east-1.compute.amazonaws.com. [18.166.215.70])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm9091501a91.3.2026.12.22.05.25.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:25:33 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v2 0/2] dt-bindings: leds: issi,is31fl32xx: Convert to DT schema and document missing features
Date: Tue, 22 Dec 2026 21:25:04 +0800
Message-ID: <20261222132506.337248-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series updates the IS31FL32xx/SN32xx LED controller binding:

- Convert the text binding to DT schema, use the common LED schema, add
  per-chip LED channel limits, update the product datasheet links, and
  update the example.
- Add the missing IS31FL3236A compatible and datasheet link, and document
  the optional issi,22khz-pwm property supported only by the
  IS31FL3236A; the driver already supports the chip and the property
  (commit 758e743362cd).

This series is a reorganization of the earlier series [1], split out to
include only the DT binding changes for easier review and merging.

[1] https://lore.kernel.org/linux-leds/20260607152002.446617-1-jerrysteve1101@gmail.com/

Changes in v2:
- Shorten the YAML conversion patch subject to avoid repeating
  "binding".
- Add Reviewed-by from Krzysztof Kozlowski to the IS31FL3236A binding
  patch.
Link to v1: https://lore.kernel.org/linux-leds/20261219095622.112833-1-jerrysteve1101@gmail.com

No driver changes are included.

Jun Yan (2):
  dt-bindings: leds: issi,is31fl32xx: convert to DT schema
  dt-bindings: leds: issi,is31fl32xx: add support for is31fl3236a

 .../bindings/leds/issi,is31fl32xx.yaml        | 186 ++++++++++++++++++
 .../bindings/leds/leds-is31fl32xx.txt         |  54 -----
 2 files changed, 186 insertions(+), 54 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml
 delete mode 100644 Documentation/devicetree/bindings/leds/leds-is31fl32xx.txt

-- 
2.56.1


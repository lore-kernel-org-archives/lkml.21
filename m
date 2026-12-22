Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974999;
	b=XypRg3ac8t+OUukhnocdLebf06KhxJ7Miyy/7LcthX9HuwtYrZONQ+jAike918j6DzIw
	 HXwxzCFiqJBG4oKRIFt7vXQpTEIjbOzI2DGD8xzfXBi+BLPZu0hMIpFIYPEpU6EI8C6CS
	 8rKU74KaF2WazaClpkk8ThNYrCdNOoU8xHMxYENHnSb3IwqxP3r/6Px8KXOo4UF75J6Zg
	 THQ1ENPO/VAJUMBS2VlKOKqeLVfubIm6PbZ9pYgE8M/741Ntusfq1UY0meP/OHExFgK9w
	 ceaWgSOWEZ3WTvFaUPAFCey0xmUomRKSq0Lx9VEjnI5stwwBR29uO2waGZx/AzjEZxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tC0/YuaOVJQERYM5O5kgxt815SJeRV9gd2haa+gFxPM=;
	b=CWuMspubIH0E8bZunqwNJ58pYI+GMLQPlqCEakro+EFsJZvGA1gLqob0pCCis4xfrWfe
	 6z6lY4Cbzpf2xCDH1VLaH7AcrCdaNRDPvxyPN0F6TMLiU+iZIXu51E/pWpXQLBJ7LxnAZ
	 Csu5AcPj25I/8wf1rM/t7GLe8mhVPtoj52xrpNfAeIGeWFLivsL4mMJvxCbhc+Tg61lPo
	 YFdcsuGYDSMzu1Z3FDolVatT34ha15GH6+PJSw9ED3ou4ZQlUDMBAFTNf3wSCc25hX1W2
	 X7HXDgo3zZJWrzOboosP23F+eF2kdC1YRdtG2MJszfivQuzUihoaKq6U0pTXLs+l5tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oek0FPYL;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC0D606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FC0D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oek0FPYL
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c56c646b924so197892566b.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:29:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797974998; x=1798579798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tC0/YuaOVJQERYM5O5kgxt815SJeRV9gd2haa+gFxPM=;
        b=oek0FPYLzGpi5gyX00nLM50wGZGbRE4Hcoa9KRRXZc7zHR9W0+xDdg4ap12NAknTjr
         FKc3fXy4ESlLCVuzN9XxM4q+NzWHhPWJ3Vf0HAy6kclfhvT+eeoKlTbLCr3V4kGYFb5v
         N1wcvPVJDKObzkCcXbadDX8dkXGnK9yObLtSkH6lhoe0xH0Cwx0RDD7PCubYQzTq/QfH
         MqIXGMJUlJgobG/lPUMR6WQNgROsPwkUqSYe1+X1OdxHEnVOgq/TDFcWxuVUBcNYSNfZ
         vaMP6SkrV+9ohrydydLhyx+PBHf9yAhws6zC9LO0Lu1oZ1tEGliN607hccEvF6DuMFsq
         N+TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974998; x=1798579798;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tC0/YuaOVJQERYM5O5kgxt815SJeRV9gd2haa+gFxPM=;
        b=gmz7tVCOS78hcIngXsPGOcVQoKNrFzx8ruEC4DBArajaIwbaB783upPtmmiWTXjmo8
         BtEn3KoCcAx7eK/G+aZlC0cZhIvXkOyD7M/f1TU4+ATHU5+Fhr4Ve5Eh/hjFAzLhN5+q
         EhmbC1gPP1+eCiLuLsx129N5RwEIp+vUFqNpDpZiyQFHxd7xHzsQ1aL4r8zJ0Jynxw+d
         KlYsfuBh/AldLTkYJqjYHAY28ka+Ykdcwz03t53BBUsxiutjk6qohMZZtf9heX1WG232
         rHgNNBrKS3MLhniU0InO6Ck9G/KDag9J0tY/WQa2ocRQMr0ijxDUWenymntIaCNtuvP7
         H0EQ==
X-Forwarded-Encrypted: i=1; AL+hErGOh1nk/ymsO1f0KA6BOuTUH+dOdG/RMXdnRWFrFHOYhY/5U8QTMmM0ZB7BrEIzau0aT5KfkJ/7iAGvOo0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoZ81n6P3lvMvl/bvNQ0+zVN24+uEaS4B5U7p594H7Qfch8U5C
	4a/LWbtXF2RSx5lLGOVkymwwcuxgFPgQSdfvDjfu5eDJQ7KLOqaDyOs4N3uwecUskg==
X-Gm-Gg: AZFdTZdh4/hh+/y5xwapGZGYrGMvMdfcPWuuGlZzYy+BB0DDGtmcWTt8OrgAXJjvQDP
	RciLnc39ZMhyqb/Ulu6LBT3AUWNRR+eH5n6jtHYiT+U/6nZ14YWM+QuTPqCpKHMfsqhgYEIHs9S
	tpfErLSo6ecezPaSMM2kMzUetr40tYonCkO/gwROW1GUuZ/Eu9p2H6ZfE9f754CUVLNpYltLExz
	wOmRFaapQRdRnZMPKW/jnZnHSCXpeSU7uVD2wQz4S8/Y1rvr0Lf/Zv750xOLcOPuZy9zsewpdjK
	u2VJOsUCKemcTy29uvbHZ12+93gf5lFjtRXn42S/fqMpHnLsx71ltgKSujBAeXnJRMlS59UFNWN
	hJtuHXtQ31UoQ/QlaitRQqu11WMiEfP7s+X1Eovy2xeNVAUsClvTX7sm19OCG4aGxLbxItQxmgj
	0STIOXflrHnuuc6eKGCx3k3ejw+/19OZkXAZgnqgdZvMMSvfjEPaPw6w2Q4EXCAXQvO40oVmtyN
	ipQnPkbyxJLt9tW8mQNAuhQoMTR0CIAeYnsvv/exRzWFu3LdeqUzcIm4eakuUFaj1d9DQigoS6c
	qyVFv8Qi4IkWqnwtyykYJnd3Rzjzt1+G3Ig/oHzEwzRRSMXmZqlzC4kJc3pgULh+Lg5lG3A1Spr
	m5XPiz5NwXa6FVLqrVhFXi6nP7QNs9D+N8qatQdwGFPrVkZm8upYSYWuDzcwWUfnDfjKiy6ssWc
	TCf+nFxFlDY4L9ZbpBqc13Y2CMZ0/of7L49iViwEUvcRuuVxa8yLQ8Y/LMrMVf70okms+Ij+PaQ
	MwOOW8mhqWpGBpuwlh4L4SI2BOwNdEy4qGtJnYgcC7Pcv/Tw9MQumhTm7bLdXskxVo5x72lj9Kv
	SkHB3wRRkP0HiOAoelsvMMz3cMSiNJM=
X-Received: by 2002:a17:907:3e0b:b0:c59:8939:43e4 with SMTP id a640c23a62f3a-c59ea811697mr229449466b.19.1797974997350;
        Tue, 22 Dec 2026 13:29:57 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3f3ae0924sm388995a12.8.2026.12.22.13.29.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:29:56 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	linux-wireless@vger.kernel.org,
	devicetree@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ath-next 0/2] wifi: ath11k: read the calibration data from NVMEM
Date: Tue, 22 Dec 2026 22:29:52 +0100
Message-ID: <20261222212954.1594349-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

Many boards keep the calibration data of their radios in a flash
partition. ath11k reads it only from a firmware file, so userspace has to
copy it there before the driver probes. ath10k already reads the same data
from a "calibration" nvmem cell. Do the same in ath11k.

1/2 describes the cell and the "mac-address" cell that ath11k already
reads.

Robert Marko wrote 2/2 for OpenWrt and agreed to this posting. I changed it
to release the cell after each read, because a firmware restart reads it
again.

Tested on a Xiaomi AX3600 with kernel 7.3.10 and no calibration file in
the firmware directory: both radios come up, and they do so again after
each of three simulated firmware crashes.

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (1):
  dt-bindings: net: wireless: ath11k: describe the nvmem cells

Robert Marko (1):
  wifi: ath11k: support calibration data from NVMEM

 .../bindings/net/wireless/qcom,ath11k.yaml    | 14 ++++++
 drivers/net/wireless/ath/ath11k/qmi.c         | 48 +++++++++++++++++--
 2 files changed, 59 insertions(+), 3 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0


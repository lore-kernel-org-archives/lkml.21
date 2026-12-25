Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798212135;
	b=dUENvzqAYpvKD9CMdJ5WO0woi4OK6O+m8sCxouvLCkqt/j03CLeDDZVVufyWY8hiiHJe
	 ++lSpoK8EnOl0mo4Mq+ugsfDHcBFI+iK+4ucfpwSA39rMRLBGYZSS1KGlSKJDNTOTW9bg
	 ZqNkJ5ANXl67MUvRokIg4XnGkEjsKNp2Qa+KsDvBSgwv9zMLpjf0L6js8HS40rvdixSIx
	 ODRDrcJ+wwGvb+EwoG6T1JT6KpsJZryYRziSVGDG8Uxw5V/giXZYW6bkUVLscoLbYfTuE
	 5FY9IzfmzF9RC2HHTTb9tqIFBwh28Np+oPv95EzJiYrI5UHdf/S3UhR65fkCSxrxDIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798212135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TK1AwJ6/3rsBdpKmgSHx7NOwlgZq06j49tfE8ITeTnk=;
	b=qxt7OyqVEfJXXEYXv7rXy5BROZfaE7cis7zHd+1FSdbeEPFYpw5XowtAHAjnA2IKsx41
	 mgmWO1YM6DISO78N3bGyPJ0ASnHHYYsLsIoHgTVgymg2CUIMiY7s2+W2OaemNTdPZJtJP
	 tW18cL+oB5SLZ0PnEfHcih1BMruxtyHEooTm7daq7b2IklPsDja9EBDkCrIRKZdCf2RCw
	 ONbJXtOt80L0pBtfVD/nu4LV4nAj2pM+fCN5QoNow5Zb8+Do1vV6c8aMAEXMlEsa5LHdW
	 THLKmUoxnmWvkBH9RKRTuk7AwKQx5rjP/q3xLs8rev0dacEJmVp/9YSFa1ohSGu1Xsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=crwClxj2;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B299C606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:22:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B299C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=crwClxj2
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f723cd65f8so16965565ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:22:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798212134; x=1798816934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TK1AwJ6/3rsBdpKmgSHx7NOwlgZq06j49tfE8ITeTnk=;
        b=crwClxj27psIZ+2uxQ6PW0Erk32/tJoOTCteH9demTcjGygiOJmYvSeXEl0CuCGPPL
         tydjZeCSQC5/+ona6dl4JPfOCuEx4PCrNZQX1SbmuUc0loUP6YtIHgR9Fr7474JCg20H
         OQLPDcY+zXnaxzKuVIH4TXKCT4nRpmCbG0C5ULk8FyzR8ZZIprssH5+Y3GanzG38P5BF
         aiavf/YJD7G1//QHWJONmxqrrAx3PZz2jtMxfpg4EN5OvGN2XhrbidIBYupey+i7FvEd
         lU4ivwsFaGZ/CBlQ6rqohflKMecn/3kGg2RhsulvsddQXE2noHCl+l5Al6n5PvOyagl5
         rjzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798212134; x=1798816934;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TK1AwJ6/3rsBdpKmgSHx7NOwlgZq06j49tfE8ITeTnk=;
        b=UMQ3nwPrFerTPxZr4thvae69QNfN7VORxjzvgeYUntliHFR+eJ8qO258OIa/6RBf88
         rP3RTIo6oJLtP7obDHlOgZi6H0ldkhxSHjhYh0mdofVHnKwqmo7UyrTnP24ekXhq7ls7
         P3EPGmOXeeDohaCfIwQQNPR3VayngyfGBbvwkVMGGVFyGp7wNhqGFz960h/dzxtvQoFO
         eP76CjbIPuZRGPoXNQqWB9SjuZQTha68L1sbj4mazJnSJ0tdSK9menyp6gnLYGhChcc6
         iHXHkWKUAs0evbwlwVIWgl51muvtMsmZyo04c8ooyiefF9heguNoLJxGu3Z+Ktyzi1No
         oT6g==
X-Forwarded-Encrypted: i=1; AL+hErGORZkk8YpBUeH6mbgjlZOYdp3pjfBalA7J8zgxapuzCR0Hm8YLHpvlCTFVkPQ5Jq6Jyf8d6ovRJjVa2LE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUe0lEcntLAgMkWgKmR74Xnvy9BX3qF4D1pcP+gQlOGYDA+Ue4
	FpNNqfDIJ8y0GTJTPJ4z4AHrW7+WzFFEbfjYPM2H09vdja9wRMiOMZQC9a1f0Zg1
X-Gm-Gg: AZFdTZe0A0Oqj2wvkEDm0uA7p14LD87E0kumvB8+qtStfpJlEYoLyAHhN6p/BwbAlZE
	kJuXK8U3vLn4Cv2PZfeK5azNTOolAWVvp8LNHXtoIoCrakOxw4suCm+Y9yzZbN1lmnyPjMVblxd
	/94s91EgTILj3lmSZBoVPoEjTre5oZFeuoJAdStVbka8StQU2RDLATdWYVwX9m2+Hus4pY8YNQR
	8olm/AztHzRffZMbweq/7TxXHc/DhShwwpstT/jUR+KxJHD39xVfRuJfuHon0Uzx/MmjjfbqODR
	F5Ow6ZoKeRk/X+d1KFq+WXTbmZcO6F3nqNpXX+BfOxTD38lUuw58wrg+7Ibn857ZKAsSETq8x6p
	M44A4BvBkxKSPJZe+xs4bG+XRjUx0RPPwWGdSW3JEwxGIJ7UJ24+LROyq7EzdCcdN7fp5aC9Qmz
	vKTREibxPjcnAJ3g5pkKRocm77PKT5u4r4OurDL10KhA/aN1s82rtm/oIGOTHCKZ3wheISuKU85
	o27IFoesiBb76i6rhDfYJ4KvObfibed18cjazJg477wIgs8xo0PjB1vEgHuIjI32C4uQIxj1QXP
	6krNBjcNl6H2zf9MM/a51s1G9lEYuc5TZz6r06KVv/yUK/E=
X-Received: by 2002:a17:902:ef12:b0:2f0:c1cb:c61d with SMTP id d9443c01a7336-2f7659eb464mr84925905ad.33.1798212133986;
        Fri, 25 Dec 2026 07:22:13 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462530e6sm15217727b3a.26.2026.12.25.07.22.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 07:22:13 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC] usb: typec: pd: EPR AVS APDO sysfs support
Date: Fri, 25 Dec 2026 22:22:07 +0700
Message-Id: <20261225152207.1323917-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

Hi Heikki, Greg,

include/linux/usb/pd.h already defines APDO_TYPE_EPR_AVS and its field
accessors (pdo_epr_avs_apdo_min_voltage_mv, max_voltage_mv, pdp_w, and
src_peak_current), while drivers/usb/typec/pd.c currently only exposes
APDO_TYPE_PPS and APDO_TYPE_SPR_AVS in add_pdo().

Is adding APDO_TYPE_EPR_AVS sysfs support to drivers/usb/typec/pd.c
wanted now, or is it waiting on broader EPR capabilities work?

If wanted, what sysfs naming do you prefer?
- Supply name: "epr_adjustable_voltage_supply" (matching
  "spr_adjustable_voltage_supply")
- Attributes: maximum_voltage (%umV), minimum_voltage (%umV),
  peak_current (%u, source only), and for PDP either "pdp" (%uW) or
  "maximum_power" / "operational_power" (%umW, matching battery PDOs)

Thanks,
Cong

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275323;
	b=t4FQtYOSkwPO6ZIhuWnTcr11vOgDVlrmSfW9QE6kpmI3/kVyV52H02JCFoy2T4gLv0jK
	 QeSd2Z1c50bs9lPnwRptKEa3pntGt/UCSQCkLEkeFZIaOSzCMstZQAuyFGwbkSSsEtwpL
	 YMRCiXEa69LhzCwWqhduQ5LrGr84akqMaTKNZ+cIXWkKjxyuoMPGrMHBGQmsUlXdkddGp
	 Ib7Akg1oC8gegWq/8qXOWjUkbfn7fl9G+IJhdKXseETbG1sDyEL5xXEBQ59gREwQwappo
	 ZZ3PL0BoBBbAz0ZFv1VyaQvQZ0AyXBmw3C7ImKWM1c6TqHW6vAcTAMIQRG+awKnko2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qs8oWdEb3CbVG1hcPiF3jEuBr/5LvAsCsG2n45kDpc4=;
	b=CBc8wHyc4GMiJFCJJ4H7pjEKANHPVofumVFpND1n/LzQKHSbINr8Bpe1JZ3dYPzrWArq
	 EfKg5/YSC+6ZsMVZl6dcJOgO16Ctnj6BNZLfW5VfQllQqn/aMHes3641ng5fIclJz1mkF
	 R55Xms4YU2N+B+sDAFr3nsuhabUgUGFZBPIM03gkgeOSSVVSNdQMZspy8cz9VqY8U1bH2
	 buCLr6RuTlI7Nrf2ohjQcOKBSPyF/QsJIVbxrjCRGI6Eh0F4F2GY3WbI2EKPROeO+yszZ
	 uEQrPImUUI2G1jVbq1v4y8V/Nobd7WyEItmScz+g3rYMrx1C5zmKbFzdvsQLtpfHR+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F2B+5urG;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA68606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:08:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CA68606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F2B+5urG
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f02f04a426so29081155ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:08:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275323; x=1797880123; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qs8oWdEb3CbVG1hcPiF3jEuBr/5LvAsCsG2n45kDpc4=;
        b=F2B+5urGhzsg6F91CeR5q3XpVKVxPG2+DOJn0ZXpdnUe5Z0lihT5/rea+Ln5z1Yj8T
         5Rj65CgwEZjesXjkrbon6YdHSImxk6CXhK/QCrbiP32/VXg1+I5+0sh5XHVIlEFp+dBX
         6MRS/9wsXhtj5v+YZtHLQMNcHt/4HJr2aPHmN4ZW7fNc4C8WZEbDZFZlpgdlmk/MNzI9
         Say1wplUXw18wtJV1UVFaG5brnVcXCXIxOZz57Ro8/t9wCuqnx45dSvtYa/DQdgIA9dP
         8b/XEIzF+T3v4YdG0illS5TaD5qQegasrEcCX1on7TX3xB8Fdyn1J5s39jJr5qdVc2NO
         V7Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275323; x=1797880123;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qs8oWdEb3CbVG1hcPiF3jEuBr/5LvAsCsG2n45kDpc4=;
        b=aAExTiCOCgSafznTb4D7IcOkfdQCVzv6u6reRmiBuTF3PCl1eP1oFEMmaMczr1/HXe
         Z+izgyPi6E9SliztvfrE/P16ugy7CeNdkOTSkVuBIfMf2e4QS3ArDgh27wRRPi3LUYd+
         355RlxsuKzfrftSq8A1T2EqZk9bzVflMzwDXxWrysDMQS2O8AChqQKaoY1LpBVkpHl3x
         r+DyJx63WkMFYJApetUpN1jeOdemBtImeKpIHf/kLltBV0CmgTrjLRqG8M5J3fdQX8IY
         jizm+705XL/pbVrLWnvodoeCezZaAgJX3y4U250CUzub10yIJSTsmgHPD2vn8FVfgE8L
         EqVg==
X-Forwarded-Encrypted: i=1; AL+hErGTrwcPM5gM0G2Yxr1ajQ5b+b9scWkoob4ylN66A9CMdmctT7rUwJNFQd8B3dEtAw7Pqkm130K0SugJmvA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQiUp8VGUTaWKPimLU3G31UausxaLT3JD5636oeNdBSIADvuaj
	CTAwOmols4LaxD3ldW79nfrbQ5xM7PdUfRoiRhcp0XA3SeEQJWvG8ILB
X-Gm-Gg: AZFdTZeSHYZNtU2y1RnpohF4qKbHDEU+StrWR+0TVjDSkqmWI/CXggbuFaCOnbY/lih
	qfHqd9fKCveqNytrP5olYzJYXc0nG03k6j3FlWVcwc3lHg9CksI5LwMLcURP76WcYQvn6/wSh/i
	43cAjMT8Pas6xrkBhRJgsL9xLBWE+u37kJ0cx3gMDmjoMrhAR9gGuNO4eYb43HdF2J7Fd6ajVjo
	x5tOmNENilgdc6DdQNMxi3RPgro9fFiU6J6RJaf0Dk478iiINB3HQRz37vjQ4mfBjIxcuL+/BDs
	/BT65C4ThI7nvvMbXN/u4ZmMYK051PL3dUC9wH3w21iwrwgwDHiZPCPPdus5vLrYEcMTvYlKTqh
	tq7Xe3XmbFSlgVH8EUUgEikgdk+jRyNqBVMhr89vxxuw+osTbqbxL2hkq4HxqqnNl3sOd49dzSd
	VBI3uD8ZBikdiHBU/HtU3Vbi/tFBsA9OKtXFUsXnOXC9B8zaNG+QZbw2d6Sot2+TUmZ6SqTikAf
	9YqHE5rV9Tc8Zh+oC5isUwZ5kLrz2OENaFA3FkRixOJrjMGJ7dacq94HSazCXNNzJO78uYRlj4V
	2qhNpgpaKuODe08r/3yXeckb66/ZbveWYurfjRMkXLPRwS1RHXezms0raEktDf2vidcR/ot69+X
	ZIVoArfKV7K6nEiGEjoQmbjBkMV3d0Q==
X-Received: by 2002:a17:902:f606:b0:2ef:effd:4606 with SMTP id d9443c01a7336-2f49f38afcamr68812275ad.2.1797275322582;
        Mon, 14 Dec 2026 11:08:42 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:86e6:5008:374c:ddd9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4fa9a6f9bsm7293325ad.69.2026.12.14.11.08.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:08:42 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: ast@fiberby.net,
	davem@davemloft.net,
	donald.hunter@gmail.com,
	edumazet@kernel.org,
	hemendranaik@gmail.com,
	horms@kernel.org,
	j.koeppeler@tu-berlin.de,
	jhs@mojatatu.com,
	jiri@resnulli.us,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	liuhangbin@kylinos.cn,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	tahiliani@nitk.edu.in,
	toke@redhat.com,
	vishy0777@gmail.com
Subject: Re: [PATCH net-next v11 2/4] selftests: tc-testing: add fq_pie per-flow class stats test
Date: Tue, 15 Dec 2026 00:38:33 +0530
Message-Id: <20261214190833.10550-1-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179649826210.3148.8670883871173722658@kernel.org>
References: <179649826210.3148.8670883871173722658@kernel.org>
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

Hi,

Please find our reply to the review comment below.

> tdc already supports a dependsOn probe: if the probe exits non-zero, the
> test is marked SKIP. mirred.json, tunnel_key.json and taprio.json already
> use it. Could 83c0 add a dependsOn probe that checks for the new iproute2
> support?

We are not planning to add a dependsOn guard here. There's no capability
flag to probe for here (the companion change only touches the print
path, not any creation-time option), so a dependsOn guard isn't
available. Weakening the pattern means the test will pass with or
without the iproute2 changes, hence it is not correct to do so.

Thanks,
Hemendra

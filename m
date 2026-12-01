Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167488;
	b=hJ+AI7Q0ItxtqOBjTqVz8UUwLw/rUW20xE9mqmpQnuxM0MdGVlT/ljWZijKaA218eRx0
	 A4u8tHw4IzWJ3vghDUF9v0fQoi+x616JeBMt0bp3OHvUg7Z/ddk50QBZ0Tth3PteYl0YG
	 Kir1hLYPp7GFTguvNG0YGhzrVeeBiAuBl7GzN9KASXiqqYNZ5vrgg/Q5+UMrZKcwgNpj9
	 H5zCB1nOfyoVZsQJGZrKQNARC/A78UDqaAjMIF9XyxXsJJ2gkHr6niXUXUl9pIm9faC2S
	 v05FvzYrNROFcb5F10cJatSg0cghCETSj/oE/IbXs/+BgmVwynRgwj2DFtShWDqZGoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167488;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=svDtg1AqdnYmVD3/AkLrSqvG9rgWEsib5Um0Jk+Aqx8=;
	b=yCGBJVPIW4qylkhHhlrW64nPNTk4B2+LGOAqdK6isRMFFIMz79AnbU2Jfi1C450RNZvZ
	 zVMoc2tepfTTwBzbDvPa7Jm4z/krqP6gCyYP99Qm9Mqtbs0m5LMRSbUMK2E1fRTu2o7CE
	 NVemrlnMvkMh1f9FsNhpowUyG8fYCTVV1CvdAULKTcHoFexJY4RUrBMCxV4HT/Dq0Z5zP
	 3SMUTwMZ29Hx3nUn+SvvXrEKAF6eAsLvrzTJ6U/oWyY3od5pyaJNjTIU4kumYnd3CZLeb
	 AGm4T/7gs36Wvxw2BffGCCCni7hwhKF+m5Qqt+1d/6YkaukLDxA76j4vTudUk3cFscQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhuD1XKd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA196606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:24:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhuD1XKd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 751581F000C1;
	Tue,  1 Dec 2026 23:24:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167488;
	bh=svDtg1AqdnYmVD3/AkLrSqvG9rgWEsib5Um0Jk+Aqx8=;
	h=From:To:Cc:Subject:Date;
	b=mhuD1XKdoxzzT3t5BXIKeaFFWckauZHq0TkzjUEMxLA/5+k1ujhtNU85fwxFf0BG5
	 uJxTN48BiB8FlWgTrEQWnSRFA/XYl4LoioA+kJmcLZjml6KiQMV2aMt4M8q6//S2uB
	 Iyzyi8CHOESIQMyQ29MmuQXBSqmD3rlHE/J27l+rSNTt4vap6/se7tlDzQhe+d01RF
	 Yzrx/Nyk0PLIW1CxB4SpQVK3r7FlKuYaxD8EdKPhULYiZYSbCYvvynuVGxIO7FGBVA
	 hqfq4bcODJC2G2oorANLAIs+nNnHvhg8Ec9PKziG1TCAml2KwLCnSFqGjscgz/cXv4
	 YqLqFTONuDqCA==
From: srini@kernel.org
To: gregkh@linuxfoundation.org
Cc: linux-kernel@vger.kernel.org,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 0/1] misc: fastrpc: fix for v7.5 (set 2)
Date: Tue,  1 Dec 2026 23:24:33 +0000
Message-ID: <20261201232434.537327-1-srini@kernel.org>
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

From: Srinivas Kandagatla <srini@kernel.org>

Hi Greg,

Here is a fastrpc fix for v7.5, Could you please queue this for v7.5.
The branch is based on char-misc-linus.

Patches include
	- make put_work scheduling lock-free to fix a deadlock from
	  the glink rx IRQ path.

Thanks,
Srini

Vinayak Katoch (1):
  misc: fastrpc: make put_work scheduling lock-free

 drivers/misc/fastrpc.c | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)


base-commit: 89f33682b2c34b12b3a7a549ba94a808f0c7c98d
-- 
2.53.0


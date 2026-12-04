Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352173;
	b=XiMy18Wl+EkNjBUkcfX4deXwFUF9kDpDoAtbkiL1uSi8s3tNOyONp1VOvh4LS59sMQFH
	 K3bwj4thnDDLLFBKSDWVHhWaDXk1pkPhEhJIDHA6XhA8F1V3v+01egyCSNBmgSAUsUapu
	 jaHHb9rrq00q5FvFrrnoc9Xj0nv9Vp3jL3GndGiAcu7gEIyevb/onJL5EQ1lc2CqR4UBj
	 PJb4U9K4x9zZSQg9sfW1z2LYHaFvSdEYDjhRIMjt+dBMPuAo2LuctTy+tZFSZiYl25R7O
	 RqZZBxcxTWpET51ofdadbJ46g5OMD6ObZ+C677Fb5NWaLhSC8ailOzachMyC3cxMhjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qpp/UK7kQCQZyaxp0eJNdaXyyP6Ltw6vyYS1nFjSPLo=;
	b=c7a4WhtPkVbERtrH+BpJzNAWwejAUTq+xYpO5b4WMtcaujVRUr/OY0ErDWJnGVEIQ2Di
	 tj4k4F3ljCmb+pamTx15s1lGaWTTHOh99NzeQn5EHywbASsTe4DcMzFnTTX7+YeeII50Z
	 cdozVjiOEq8HApoEtx+TE4q978eSNt6V1E1a7v+IIAOuexYQLfImqoVA717J9pZIsJUjO
	 zYVvO5Q8t6semmjK8bswmmRYEoooT391pN4R3vrB/9AM5mfbbE1T+/c+5dU6wXiDbxpCH
	 +URKyrZKe+5KFL6x+O+4rAszlNliKH6rT53UraYonmfWTxKvKDd+GrS/2mFpc3ytd0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DqwD0Rzu;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D12FB606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 02:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D12FB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DqwD0Rzu
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cdece95eca4so256555a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 18:42:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796352172; x=1796956972; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qpp/UK7kQCQZyaxp0eJNdaXyyP6Ltw6vyYS1nFjSPLo=;
        b=DqwD0RzucLcS9CInm8V0aOw64r4sGNaS5NUGGU0jOw2JGwaYAbK+hgkGdk+l/y7m22
         izjqgsi4xYU2Qk8ctOBRV5oDzdCaZxLViZq4UnIifOvleby6ImY7wep8s7KqvWQ+sDAw
         35j61lO9Lr3CFFsxeYK8nEVz4tUozkqp+vjXrwuRBNPhZOCGugd49LCjgsBy42azFFUu
         tUBrVsSAMAnuhYrfmfshPJEkV4+CuV3Qj5VP/R8cxHyXFXwb5MUTORjLuPCU1JwBs/2Y
         sSjntkGofArDrZn12Bh3VxT1SaelYPHCO2I7gg98DinnA7TtvfRW5ObN9Z9N6UVdEYoC
         d2Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796352172; x=1796956972;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qpp/UK7kQCQZyaxp0eJNdaXyyP6Ltw6vyYS1nFjSPLo=;
        b=afKBvj0fdeoKD0ISHGsSQTtZuwY4EAw+knLgC9ahI4vlUl+BIPBDYOlq8gMOYhCANj
         1cs1jP+QTPcTxfVNFQRJ5nmVmyGrCGXaQABwpAHHHuv9tl4OD2jEot0St4egWxw9LBXR
         QGB03OeSvT+ig0Ava59otYHJc1HA2jkd/eHhEAZEHjmd95m0ruSufY18gQWiBTmkOow7
         fQPjCyw5aP1ExJFvouuhrQmQFam/typBqWtuUdJLRcu10kbES2XmdfB24zXJ5WqkKgKw
         3l/fHQvCS7dBDn41kF0aJDWC2a7CdaSUi2esaWDXmlKeG3YVWsP4c8/8LqfN8a7W83fz
         31mQ==
X-Forwarded-Encrypted: i=1; AL+hErEn9wblPPB8xm1Pk6m80JNLqlkLZdQeUlsQ3ymOd3OFaInG08h0mGVWBC0l6cQ7RGc0FkdyR/On0fPn2Po=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bsqKIDhcWsR+KAsPXsGxdVYPn1mOxLmjeebaXvukz7RhEQXV4
	EMDL3NRaF+RdN1gJQfRU4PJ9wZr12tKYkwiANzCOrfq8Cq4xrNm/zcasqkjnQsOY
X-Gm-Gg: AZFdTZdkEi1B+N73IQsM6DEK13mAwA6mfTtLQZr88AafDaLSX542a/ArIzhH9HjpTHI
	OrYGeaS5Dd+WpTNoKbNwt7Nico2LFvR8dYXdAe2UzmKibgsMvMp5ntbY1QZbUWHchD77O7quXW3
	9FdWePKe/izw+sgIgSTJMNgR1B8XsJv5R+vmsuRAsXoYIDYM6aWgfGCxqvsJxbmgH3X3DVCINQ5
	TEG9fHCaF/78vaoCyzB1iwUEIvDZGAmql3ksosJFVcwaV55Sv6/ueu/zS81PDSBwAPnrY6KOJ+u
	8wcRxxZ/KUXL2FIAwFlz5iMwSyMNuZNGpxSKzk0nZhbqItN+niMK35h5dUQ+twUiUsuNGcc1sYi
	OV4obInYQpPSheeZB+97CDM921F9I6WiPjLAJKFdPw/kev1IRPubNFZfxvLCcZtGfsvqnZt/oH2
	GhXGWpAlcTYMpfkbbd5hCYAavy9JV2hoCEvN1IvPb726xoCrBydlkQP46HIH/RuDvb8Zgtf/yPh
	W5v+gfkC9+NbF5IbN2ZVV9SNs+6Kf/DbLT0PrTgOSZjMUr0X2wAyrDZ6VZlGmy/oqKExPS9fVxT
	dE7u3NI2mWD0HMdBKS+VzGUvZC9AZ8T+nxJUyzvNn8yykPWaUXnzZt/Dgp9vvav0ALd6cQ==
X-Received: by 2002:a17:90b:4acf:b0:3b3:ba43:54c0 with SMTP id 98e67ed59e1d1-3b5e060049cmr445582a91.15.1796352172006;
        Thu, 03 Dec 2026 18:42:52 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5de04dbbasm1238463a91.6.2026.12.03.18.42.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:42:51 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] mctp i2c: initialise read bytes when no netdev is selected
Date: Fri,  4 Dec 2026 10:42:10 +0800
Message-ID: <20261204024210.3013397-1-ericyunlinchiang@gmail.com>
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

Commit 2a14e91b6d76 ("mctp i2c: initialise event handler read bytes")
made reads of an mctp-i2c address return 0xff, but only once a netdev
has been selected. Before that, mctp_i2c_slave_cb() returns early and
leaves *val unset, so the bus driver sends whatever it holds (an
uninitialised stack byte on i2c-aspeed and i2c-npcm7xx).

The slave is registered before any netdev is added. Two in-tree aspeed
device trees set mctp-controller only on mux child busses; there the
netdevs appear only once the mux has probed, and not at all if that
fails.

Set *val to 0xff for read events on that path too.

Fixes: f5b8abf9fc3d ("mctp i2c: MCTP I2C binding driver")
Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
I came across this while reading the January read fix. I may be
missing a reason for the no-netdev path to stay as it is; if so, I am
happy to drop this.

Tested: a local KUnit test (UML, KASAN) that calls mctp_i2c_slave_cb()
with no netdev selected and *val preset to 0xa5: without this patch both
read events leave 0xa5, with it both return 0xff; write events are
unchanged. I can send the test if it is useful. Also built for ARM
(aspeed_g5_defconfig + MCTP_TRANSPORT_I2C, W=1 for drivers/net/mctp) and
booted on QEMU ast2600-evb with an mctp-i2c-controller node and no
mctp-controller bus: the device binds to mctp-i2c and no netdev appears,
which is the state this patch covers. Not tested on hardware.

This change was prepared with the help of an AI coding assistant
(Claude); I reviewed it and stand behind it.

 drivers/net/mctp/mctp-i2c.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/mctp/mctp-i2c.c b/drivers/net/mctp/mctp-i2c.c
index b02476d33..26e8ea7ff 100644
--- a/drivers/net/mctp/mctp-i2c.c
+++ b/drivers/net/mctp/mctp-i2c.c
@@ -238,8 +238,12 @@ static int mctp_i2c_slave_cb(struct i2c_client *client,
 		dev_hold(midev->ndev);
 	spin_unlock_irqrestore(&mcli->sel_lock, flags);
 
-	if (!midev)
+	if (!midev) {
+		if (event == I2C_SLAVE_READ_REQUESTED ||
+		    event == I2C_SLAVE_READ_PROCESSED)
+			*val = 0xff;
 		return 0;
+	}
 
 	switch (event) {
 	case I2C_SLAVE_READ_REQUESTED:
-- 
2.53.0


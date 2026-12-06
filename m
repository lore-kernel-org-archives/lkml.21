Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796568055;
	b=C9IlSgJYHarsjF96LxCxrRQYNP7rXgcJwlofGmfFiZr7fEROrdG36SDTJ/eD22g4WkDk
	 EriqyS2FIOGSFDBTHWTIBkQXN1S9gSXObq2LJ1BqFgX5lgN41vE1RKXTcuCBUEpt2H35W
	 QirG4isytb1brM9sGevWTB9XNdDQd4wzjPFyybBWM/U6xpQV94holloIpKcZUoG2s/Gdz
	 6+EBInwPNriP5g6o0A0CHo0l6EDDyiCCn4mZ2scRrm9UJ0gThxA0ENrqO5PaW7BbMkrqD
	 4yNeY8+MuIO7XnvRyT39oogCACCDpwll+7uG1ZPOe3t+Bp62HdJh4aDfTeWlpsG/GTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796568055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mcaX+Pkcp3bE1w5HiIV8VhyO+JvOmdZgyee92xrYR8c=;
	b=C1Jb4kcn9knU6gc/+rdU8W7frZfaQ1oRlZk3Cy72htflD6ANqEeEfrbiBev8H2uua+BC
	 dg0ZQlmujYqY1nJa9Qm/isOOZKpFtV7awbQBWxqSxpE750ZPvcbs0zFmLAben+xSyPKF1
	 ccNA+tYrvRa+tAV9ytCTuxp+tu29iRbrBkgWU0QcbersArv7hbP1MzkVLMuWkyXYz/B6J
	 EEz4Z+tbpopjXbEcfzWCObQjcfX2MG7WWpTEobI3rcKxF1eATwLyl37iYMq3qe6xrks3P
	 CADLVKgqDsoEHtHUIKsGDgFHcNtb/wZIdBwSsGyYWohtNgQpCCvNc2s9yH/iRmY0xGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8d8cKe9;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E44606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 14:40:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78E44606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8d8cKe9
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso4123550eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 06:40:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796568053; x=1797172853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mcaX+Pkcp3bE1w5HiIV8VhyO+JvOmdZgyee92xrYR8c=;
        b=g8d8cKe92h+NzG3tPK08UN/bSKEBaWrAfuZMkDveDsvbp9pZDMoW/PRuAgciyfCCns
         Jb3owQY0aNgX6ilRo2c/p18NCr3A254dwfdv3eFZRdHb1Ca4DUDsToyjRM0010j5mIvE
         ZCG+Vz9JNN/GeVHdiZZz2uJFTNzQlhYyQlfw/LfS9v10Tf+/Eyl+U3GVXoWxBBGF+j1e
         f5fuwT28fwg4gKD1sfgFr7qrtLVuyNYG5gBYGUqzBVFJ6rgbR3r9JKNOPaf/wP1Cwd9C
         8PN7vO6BF1+qGDgzIK2IIhW2GYz0QeqMDLpQpLm17up2MzbRze1Q4DPBy/g+Vuk3IpGD
         jdPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796568053; x=1797172853;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mcaX+Pkcp3bE1w5HiIV8VhyO+JvOmdZgyee92xrYR8c=;
        b=PYITwtAUyD+65x2BU+y2TkfuP3ccd4itlggROHYQSnFSOr76XpKlIw2lDiIXTFiowa
         XL8J2FD4dGCRj+23T5jOJ1F+z0iibUyod9uRTqdJ6EZdRRWGvJehaDDcU6GQA6FpbJhd
         BJhDnZ7zrWSxu0++VbxoQXM/RbPiTnQQ1S8ZtLzALIptkTyKw8dpfrJtSVgbGEmA7bXk
         vkU27ckmam1zEMrZZRO09l9vqdOWLPRFYcyBK4+ZlnuI0OWC79NhpfOH99MpiruH4c61
         ISBzTDtRbb9uPfVR5NwNbQ979HtLrlPiA4st2WRiFBT8AI7BawANKtbG5jvtMKeJxrVF
         uLrg==
X-Forwarded-Encrypted: i=1; AL+hErGLzfX2nT6WkLDw98Jd96qAk1xD8159HrfW1NMxV8PC7CpqfCM8zdZ+IYLP9kMyjVtb0mbVz0IOrIsO4/A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUN5iqg7YA63XoeGjqrZsS8E0s6gxyBHjD4oWF8zTRHaxVkIOp
	OPDntdLOpvNjJr4byAfn8SNpormwKQ8WSrHijnmmWnvZOO7vLK+w6NpL
X-Gm-Gg: AZFdTZec+AGnu5T6GWQz1qAcbaEd6ze8uGw2QAyIeM3N7cXOlglNsqMc8UJ1/24Dv4x
	2Xn4wpBwQspa/w4rn2K1NGG5dN+yk+POGtc9VZv3LgW5EWNUyRhQOaOYhltBuRrGxmHbKUeDRrJ
	eZpqxBru4DEXYG6ssuuYfpVXJ72w6UpBgExnZXagpI9/KbbhsZeg6hj4wKyPXfghGEckqS76kcH
	G4bPcbKufWDMhWd5GC3/KuKaPuc5rT/0KNAKZdoMaSbD+JfS8+hTZDBuYQIwTBZrzL7CEMoc4MV
	6MC8Zpr35IOPRtWaghfeTmEr//GfbCxSNGfo56m/irBOYcJqs9noJ69gP4CLsJ8z/SJRjT2bYVZ
	CbXLBy4Az5V41rFC/sS+aFEBXTREB4cZxFXaOMCm2lnP8/uqIwoB061SDsG01/2DHzYqigknM2l
	361t/hng44jt4jGZkkfVL2Og6f1HDmajC8wFbHeoadF2nPI+leyZmeq1X7V/hCGmvlUMPjPlXai
	Bs5ggySJVu7JkLCwhIVBt83uy4PTw7NOeRxt8gvanMRmKwHUOotWjLvTA9FEYgf4jJigpWDY09w
	EDmhHW6bEpB2ImDF0kRSN6DuV3vY5czpzZ23kQ==
X-Received: by 2002:a05:7301:10c7:b0:387:4c27:ccf4 with SMTP id 5a478bee46e88-38751fe211cmr10658589eec.4.1796568053361;
        Sun, 06 Dec 2026 06:40:53 -0800 (PST)
Received: from user.. ([2405:201:c052:b08b:98e7:3869:1e42:af48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm34992750eec.14.2026.12.06.06.40.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:40:52 -0800 (PST)
From: pavankumaryalagada@gmail.com
To: anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+e0abb1d45ac291ebebeb@syzkaller.appspotmail.com,
	kohei@enjuk.jp,
	aleksandr.loktionov@intel.com,
	Yalagada Pavan Kumar <pavankumaryalagada@gmail.com>
Subject: [PATCH iwl-next v5] e100: prevent shift-out-of-bounds in EEPROM access
Date: Sun,  6 Dec 2026 20:10:38 +0530
Message-ID: <20261206144039.7882-1-pavankumaryalagada@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Yalagada Pavan Kumar <pavankumaryalagada@gmail.com>

When reading the EEPROM address length, e100_eeprom_read() can return
an invalid length. This value is then used as a shift count when
calculating eeprom_wc, resulting in a shift-out-of-bounds UBSAN warning.

Validate addr_len after reading it from the EEPROM in both
e100_eeprom_load() and e100_eeprom_save(), accepting only the supported
6-bit and 8-bit address lengths and returning -EIO otherwise. Also,
check that addr_len remains unchanged during EEPROM loading.

Reported-by: syzbot+e0abb1d45ac291ebebeb@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=e0abb1d45ac291ebebeb
Signed-off-by: Yalagada Pavan Kumar <pavankumaryalagada@gmail.com>
---
v5:
- Validate addr_len against supported 6-bit and 8-bit EEPROM sizes.
- Check that addr_len remains unchanged during EEPROM loading.
- Address issues raised in Sashiko review.

v4:
 - Squash the v1-v3 changes into a single standalone patch.
 - Prevent addr_len underflow during EEPROM probing.
 - Validate addr_len in e100_eeprom_load() and e100_eeprom_save().
 - Use BIT() and cast the result to u16 for eeprom_wc.
 - Target iwl-next as requested by Tony Nguyen.

v3: https://lore.kernel.org/all/20260816113754.22900-1-pavankumaryalagada@gmail.com/T/

v2: https://lore.kernel.org/all/20260810083355.21631-1-pavankumaryalagada@gmail.com/T/

v1: https://lore.kernel.org/all/20260807145626.52692-1-pavankumaryalagada@gmail.com/T/
---
 drivers/net/ethernet/intel/e100.c | 44 +++++++++++++++++++++++++++----
 1 file changed, 39 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/intel/e100.c b/drivers/net/ethernet/intel/e100.c
index 29960762e64a..1f7578fa402f 100644
--- a/drivers/net/ethernet/intel/e100.c
+++ b/drivers/net/ethernet/intel/e100.c
@@ -744,7 +744,14 @@ static __le16 e100_eeprom_read(struct nic *nic, u16 *addr_len, u16 addr)
 		 * complete address.  Use this to adjust addr_len. */
 		ctrl = ioread8(&nic->csr->eeprom_ctrl_lo);
 		if (!(ctrl & eedo) && i > 16) {
-			*addr_len -= (i - 16);
+			u16 len = i - 16;
+
+			if (len > *addr_len) {
+				*addr_len = 0;
+				break;
+			}
+
+			*addr_len -= len;
 			i = 17;
 		}
 
@@ -761,14 +768,33 @@ static __le16 e100_eeprom_read(struct nic *nic, u16 *addr_len, u16 addr)
 /* Load entire EEPROM image into driver cache and validate checksum */
 static int e100_eeprom_load(struct nic *nic)
 {
-	u16 addr, addr_len = 8, checksum = 0;
+	u16 addr, addr_len = 8, eeprom_addr_len, checksum = 0;
 
 	/* Try reading with an 8-bit addr len to discover actual addr len */
 	e100_eeprom_read(nic, &addr_len, 0);
-	nic->eeprom_wc = 1 << addr_len;
+
+	if (addr_len != 6 && addr_len != 8) {
+		netif_err(nic, probe, nic->netdev,
+			  "Invalid EEPROM address length %u\n", addr_len);
+		return -EIO;
+	}
+
+	eeprom_addr_len = addr_len;
+	nic->eeprom_wc = (u16)BIT(addr_len);
 
 	for (addr = 0; addr < nic->eeprom_wc; addr++) {
-		nic->eeprom[addr] = e100_eeprom_read(nic, &addr_len, addr);
+		__le16 data;
+
+		data = e100_eeprom_read(nic, &addr_len, addr);
+
+		if (addr_len != eeprom_addr_len) {
+			netif_err(nic, probe, nic->netdev,
+				  "Invalid EEPROM address length %u (expected %u)\n",
+				  addr_len, eeprom_addr_len);
+			return -EIO;
+		}
+
+		nic->eeprom[addr] = data;
 		if (addr < nic->eeprom_wc - 1)
 			checksum += le16_to_cpu(nic->eeprom[addr]);
 	}
@@ -791,7 +817,15 @@ static int e100_eeprom_save(struct nic *nic, u16 start, u16 count)
 
 	/* Try reading with an 8-bit addr len to discover actual addr len */
 	e100_eeprom_read(nic, &addr_len, 0);
-	nic->eeprom_wc = 1 << addr_len;
+
+	if (addr_len != 6 && addr_len != 8) {
+		netif_err(nic, hw, nic->netdev,
+			  "Invalid EEPROM address length %u\n",
+			  addr_len);
+		return -EIO;
+	}
+
+	nic->eeprom_wc = (u16)BIT(addr_len);
 
 	if (start + count >= nic->eeprom_wc)
 		return -EINVAL;
-- 
2.43.0


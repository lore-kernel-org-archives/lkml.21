Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890260;
	b=AP4wwYIdeaicHdc5i7rlsAD4ytkzOoRE2I3EB4TgnHgue8ZUbNlgeG1Ow9bfYqYCskRR
	 DL0IUMxS/mLC7CCoK0HHZJq4HYGlAj6126doyJi5xphKo1+dxcJSwfoDBl2UZhxcxa/9I
	 OSZR9LdnP9XB8xBBemPTGv211NyEhApXkETYWJvHYv1KEdbpPCUhjkMhU5pxILw6Tc/RF
	 iEqknPXCuS4Tk1cior7w1pmOWtcAyXeKTEHFRlBbJZGl00sqAJsr9b6iiXjb9CnZULDkr
	 GK0HdOnuwXxrmpoSytfeJlApehTNT8mcRNpRySGX4gjhaCuqohcOYDyYHvwcY59beQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c8UKIi+QrBxifrgIbWd0z8ax33TW3vQGN67mKH2BIuY=;
	b=4zV0oIHkcTl+s88AV/LNvsRZp6Pp7lVmQ2BoSESZNhiDwYpss3plfrd1pAa+kyKu2e8s
	 3afFddB7tJtDneYmffVEWsiGVlJiBKST18hvFrcxlliEbz4iu2G3E5u/2StOeB58Hxoe7
	 cQzUQQrmZyM8pRk9jvNwAUlnjAHgEJbfgZXZUEAqO9qXVIvFPOlHLVKp7uhuqg9dhXkYl
	 FoHXKRQ+Z09YOKVO3QJ0Xb9B6LFhxMgXze2tVCpLFIogf+DL+a9ySHO9AEdjUTgMIMbgv
	 D1Nm2ouU0h2Z0VUQNUzwkOKuhcz8C3hmG+DGeIhZ+qEhzts2ZNyWoqlsKK31m4k3Y7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ih9Ji/3D";
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B7C3606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B7C3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ih9Ji/3D
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-92134c4592dso4053786d6.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:10:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796890259; x=1797495059; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=c8UKIi+QrBxifrgIbWd0z8ax33TW3vQGN67mKH2BIuY=;
        b=Ih9Ji/3DVwxQrxmtSiMbupzdPnttDcM9JPeeXATeeeb/g5XFGBkePKmn4nFMec1cjp
         8NON2/sHSJ1B8cNEu/Gh1vaByqI9jJ8at13B2EA1Lv80y8mwWlBjrCEoKPsHjKe9cx11
         U/Sz+JQY74/E3fXDofagFeCsJ3eYl5pEj+AK4QrQ5WsxXapW3VxZZXvW2tl1iB5gH24f
         TbrmksHuFHI4Ua2Yd9iq0W1dwPDiqRcirTA5KCbiHz+ES6oYcIYVBPNE+TKR8YITp5Px
         8RR17zjJydoT2ERbSfoLLekFPqyBLItO6Zyz7fqLPzW/PaS2rSDsfEpvPwE8/cOyjmVV
         6H7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890259; x=1797495059;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c8UKIi+QrBxifrgIbWd0z8ax33TW3vQGN67mKH2BIuY=;
        b=Tqv1G+3tlIWrvSiSpkxdZCHgoNX+I2MNHVMaTg6zaAV0c9GTA0L6HN+Q/eO7T1SsCT
         VJudW8yeRG0H3BCt+w6+BLUxxK1NSMLMFWanYa3wUyf5FiliuYOEV/eJMHbnyMemSTOL
         QtsBVWipIairwZeoqFr1zSKoXRFG2GyI6mvMTNCow/Jx11pRKPFM20B+maUJyQbM+3k0
         B9ttswq4b7q2ac8KIWWeHQtRIYXWWIZTinSHflIhi/UWz74U2Xp9DnxCAMvZMco7gBHt
         68xXufWIogVdCHMalTtu+UB93+HPVfycVtE9bYOMucf+9xdlNGqe5Dkst5/o+JVatTgx
         7MeQ==
X-Forwarded-Encrypted: i=1; AL+hErHehQjP5iiWlgqjHTKWFLyp36Ea1y/mBVmohICiJtvwAUBkOQzwezS9n6iOXW5IlfSkfi+udtzesp5LwOw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbwerud4olrkz4arX9ZwwvdU99M7FDiXx1aq05MX7NdAvFJNsr
	e+lIayHiKiwQwwVr6adG9E8bO7+9bjUz9OII4xSqfJ5zjKEt1T1Bz1ei
X-Gm-Gg: AZFdTZc8VXCUpENTfxJSPqly6eYurvlDdvvaP1J85j1Bde8Kem64II/xL8CJYCjeBy8
	pOgTWSTfa7xC30k6jaDDDXvIzSGghIyWuh6Zi58oAWH4JNpLUmKQaoebZKzLwginTXkz7xj+9Q6
	P4nDhzHfggo5ug3Z5sdeiPJkRhG4fNpHIrYzMiSFiYY2ngNIrTwcrkCkS5i0801q3Kk8fEO5b4Y
	pIZMge4bTKrnZGvSt7NT4cv7A0ntvesgluY+to02FNbNWe2Jq0r8/FZKZwszhyzGXXBdMtCsS6W
	jyazqNUXIHrwlDsD6KNtN+WqSWoNoXNxC08lZDlqEFGdYCllFhBYWDM5IDR5aABwR/ghq7YduGu
	GdLaudu44L/Yrdta06MYZuJkef/mqgB+uZtawErsrrzpw9C1x44Gj0dBhgim9Vy4dnggfg2Z2e8
	qzv5Xz+BWVTK+Pr6tHRBVEsaj86a/Y2mgxvZrhCdPc7CXxoF9XtgVw0egHpliYig+eJGZ92Yt0L
	u9zD6MIzJKL7q5yicfkSr4hpCBK8AarQVJyCKE2n8fjb+cfhga+1d9iqv8WtEEKnqH1KGpopyLG
	WK01vkTMJxVwikqnF435fi3KznatS6d3yUiPXRxD9P16tPRhy8gIfO28jPfgrpsXymA=
X-Received: by 2002:ad4:5ccd:0:b0:91e:9b17:2be9 with SMTP id 6a1803df08f44-923c3701ec1mr77460106d6.36.1796890258869;
        Thu, 10 Dec 2026 00:10:58 -0800 (PST)
Received: from mango-teamkim.. ([129.170.41.116])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c316d26bsm37211136d6.29.2026.12.10.00.10.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:10:58 -0800 (PST)
From: pip-izony <eeodqql09@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Andrei Kuchynski <akuchynski@chromium.org>,
	Benson Leung <bleung@chromium.org>,
	Jameson Thies <jthies@google.com>,
	"Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>,
	Johan Hovold <johan@kernel.org>,
	Hsin-Te Yuan <yuanhsinte@chromium.org>,
	Jacob Riff <jacob@riff.dk>,
	Prashant Malani <pmalani@chromium.org>,
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>,
	Kyungtae Kim <Kyungtae.Kim@dartmouth.edu>,
	Seungjin Bae <eeodqql09@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: typec: ucsi: Use the Swap to DFP/UFP bits for the data role capability
Date: Thu, 10 Dec 2026 03:07:23 -0500
Message-ID: <20261210080721.219855-3-eeodqql09@gmail.com>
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

From: Seungjin Bae <eeodqql09@gmail.com>

ucsi_register_port() derives the data role capability of a connector only
from the Operation Mode field of GET_CONNECTOR_CAPABILITY. It reports
TYPEC_PORT_DRD only when the DRP bit is set, and reports TYPEC_PORT_DFP or
TYPEC_PORT_UFP for an Rp only or Rd only connector.

However, the data role swap capability does not depend on the DRP mode.
UCSI 3.2 Table 6-17 says the Swap to DFP and Swap to UFP bits are "valid
only when the operation mode is DRP or Rp only or Rd only", while the Swap
to SRC and Swap to SNK bits are "valid only when the operation mode is
DRP". USB PD 3.1 Version 1.7 Section 6.3.9 also says that "DFPs and UFPs
May have the capability to perform a Data Role Swap", and that the Rp/Rd
resistors do not change during the swap.

As a result, an Rp only connector that reports Swap to UFP, or an Rd only
connector that reports Swap to DFP, is registered with a fixed data role.
data_role_store() in the typec class then returns -EOPNOTSUPP before
calling ucsi_dr_swap(), because cap->data is not TYPEC_PORT_DRD.

Report TYPEC_PORT_DRD for an Rp only connector that reports Swap to UFP,
and for an Rd only connector that reports Swap to DFP. The power role
capability is not changed.

Fixes: 335e3eff220b ("usb: typec: ucsi: Update connector cap and status")
Assisted-by: LLM
Signed-off-by: Seungjin Bae <eeodqql09@gmail.com>
---
 I found this by static analysis and have not observed it on hardware.
 Section 6.5.9 of UCSI 3.2 says "If the operation mode is DRP, bit 2 will
 denote whether connector will accept any data role swaps that may be
 initiated by the port partner", which conflicts with Table 6-17. I have
 reported this to the USB-IF.

 drivers/usb/typec/ucsi/ucsi.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index 9e453d216c16..2464709654cb 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -1864,9 +1864,11 @@ static int ucsi_register_port(struct ucsi *ucsi, struct ucsi_connector *con)
 	if (UCSI_CONCAP(con, OPMODE_DRP))
 		cap->data = TYPEC_PORT_DRD;
 	else if (UCSI_CONCAP(con, OPMODE_DFP))
-		cap->data = TYPEC_PORT_DFP;
+		cap->data = UCSI_CONCAP(con, SWAP_TO_UFP) ?
+			    TYPEC_PORT_DRD : TYPEC_PORT_DFP;
 	else if (UCSI_CONCAP(con, OPMODE_UFP))
-		cap->data = TYPEC_PORT_UFP;
+		cap->data = UCSI_CONCAP(con, SWAP_TO_DFP) ?
+			    TYPEC_PORT_DRD : TYPEC_PORT_UFP;
 
 	if (UCSI_CONCAP(con, PROVIDER) && UCSI_CONCAP(con, CONSUMER))
 		cap->type = TYPEC_PORT_DRP;
-- 
2.43.0


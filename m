Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798359762;
	b=lGRD/daEOU9LL8Mh+NUf8HdtrBp2+K69+nAh3DxiworRxuRfgBPY8J5MbFncokCwvIoV
	 QHVJSdF7qAnd+mlsEFRsbsRGj0OwrSdCgVtLHCpL+vTh3flbHpp5r9pgRG14cD+dwOOiP
	 Pu/Misjt0trB/+Praju3AQxqvcM2/AK7ufl7LBxdk+9NimbMPg40jhGg/7J9X54Rp9uKC
	 p/nWaZqpa/kFoJR2gimHGdP7RmQuJeYOd463l/BtHNHPVQKp57O2HAvZyCe4ozMmPGKKw
	 uv2Yu5Dw7Rn15v2qamDPPoJ0solAu3LwghY9WR/QN3B/b9wjA4KRbv1h5tyRnrlMX+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798359762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vhlLsm6UqoXXpPxhu3XnPe28ZmfSYhZbizWP9Q4SpVU=;
	b=NmXtXM+VDEy853lpP8uK3yS9ogkSUq5pmjfCf+nEl4D6ZbU6NpZdg9BmE7Po493EdkmG
	 tNRcQmBFwFhzKEX2j6q6L1c1O/MyjYcDiOUz8ZKnWPoox/OCqVhrpMc4eVlMJL84/vTQg
	 7PjHJf0fTgtpQ7i2DF8zTFEyUXR3AmIMRXaIhv02ojOjrjEsOTfDd37IX/z8VTEqptjru
	 MTAE+WxFRE6kbpVBz3OW4FKUQ8wcmgeYumzyMKs4CiYbQgc7uWreJC2/WI7BfKNAXKnXv
	 7Lbf0/3rvtJs2+rq/mcnbhJFI3Q8qy+fSv+0k5KQh71K6y+kbObE/f9usl7NOZCKagQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aaO4cgur;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFC40606A320
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 08:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFC40606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aaO4cgur
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce3ea79807fso3248711a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 00:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798359761; x=1798964561; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vhlLsm6UqoXXpPxhu3XnPe28ZmfSYhZbizWP9Q4SpVU=;
        b=aaO4cgur0nJz54lT5FiTMPU0D8ctgzTkapQWrlHa/u2ArBp884Wu3ogK0s/kLnlVnQ
         CJY/uOFse0nko2WQ1pcEQ4TlSRojZb14c0SGu8LGMI/LabhEl8sN3fwvFOz1ke05U5vq
         yyaVqWpBb/U+6dLJ2vavb7gxA8USRMkBdxeR+W4UPozgfrn9Ow7fIB3d45FrZBXJd5Yb
         qZ9e/GxeWLF7CjEAdQZVxjVOCmFzP+WbrfR5GCHx5VnVcIbzNSpE77yfrjztlYL+W6KT
         W9TRWexJkljn05zNrQlBBmevPplQxlIBWRUTjFPATN/jeMtsXADluDMmhdKovozwuucx
         V3eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798359761; x=1798964561;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vhlLsm6UqoXXpPxhu3XnPe28ZmfSYhZbizWP9Q4SpVU=;
        b=haJ6qINPlp+B2hH5z+pOtob8APkYbYUtSVmurzT3AVFGgxiK+W1BPCSdcYfV5/pSpp
         fJodUFYXgX4ms4eXCDbbG7GPtkE96bbw4I73pLvvnDxNoLYOSwilrORSwJ1CKkh0HFAX
         eRCfmTze752KjAhH0qsprTmRU4JxtfZQwwRyvwQynU1F5jnJlPPC9RcnF5LiVp8OJFDU
         mPyAI+wCCJhA4siNSRgbBvL/JZbTuOOmv6oOZDi/sxR64d7YvOnIZG68GY8oibb2tWLa
         sj51SePqTkXdiRZG57QOvYyXzRYvrTfLUD+hR0jG2NmPBqbGFUuj0zck+bdZFvJfB5B3
         eiiA==
X-Forwarded-Encrypted: i=1; AL+hErH6iHWu+uTbKnuVw13GYlD6bPoU2rDGx7E+RrDw27WcFdUk71tNrTGi2wWl/YguGiew3KV3mUXwoCqcoXk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNrBToffShMRA7Re/Vnseu02IN6AgW/aLXjrhVkYLI/Pqh1XXp
	/8MaH2Rwx+884cYUsB91z4+9If1JNY+o8/KKfzkLEe9MlWfwWHkNGRnn
X-Gm-Gg: AZFdTZfIB/hBsZAgXGBCfggdKTwGgtWyaSB6VmKYNfPMcqnifIBdOQNFPzcB9iJZgVC
	ef3Cr0MV+065cwZIrs1nks6Mizrna34mqnj9dUybVj7wg1arFSIvLZMdrJoHUM53uJOZs5TiEbW
	MRUr1NICFeMDZ42PhiMoMQBhaMwR3OVF3tO8VMasW087Azee+9BMz2F7mkDQIRKOFT5YatnnkZO
	QoqjMNODyN0R3BvxVW1N4Pae7Pabt2Z28Se18b40M1VmpQ/z/cJZQdkH9xdDdwOuPS5jTdIgajU
	AvQM4HN4lzqtjqbkMS/rWfG0ukNZbxztA0PK8ohoikZtA/0BoBJxe1S3q51F1Vvr3F6JYIMc8Y+
	vo8llGipcUMOZSCHzTzNaxsFki5wRF7N+3W49lA2lRrseSs2rPe+2T/cHqxL2lHeQeOHr6kl3Dm
	h4RMi9mWmsmG2vYDnTJ32IkYI4Cnjogtga2/T/mP4utiiMcrxoiO58tca5gbPFr+XCJZ2Rb+6xt
	fV5PgfWjrxx+BVRLHAXlrtYyK4gez2j763lin/mlaoPOc8C1zxxKq+o6Xiz3Af2Fdmb2NqQdagh
	N6Ayl7/AflkfkBCq73b3jTV1Tx+gf3JNw19WKtq/WOHjBg==
X-Received: by 2002:a05:6a20:7f81:b0:42e:8e41:388d with SMTP id adf61e73a8af0-430dffc7e66mr15791095637.49.1798359761123;
        Sun, 27 Dec 2026 00:22:41 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce47a0ecf04sm1668707a12.28.2026.12.27.00.22.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:22:40 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: David Heidelberg <david@ixit.cz>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 2/2] nfc: nci: clear hci_dev->conn_info on connection close
Date: Sun, 27 Dec 2026 15:22:29 +0700
Message-Id: <20261227082229.4072512-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261227082229.4072512-1-congnt264@gmail.com>
References: <20261227082229.4072512-1-congnt264@gmail.com>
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

nci_core_conn_create_rsp_packet() stores a pointer to conn_info in
ndev->hci_dev->conn_info when cur_params.id matches hci_dev->nfcee_id.
When nci_core_conn_close_rsp_packet() frees conn_info, it clears
ndev->rf_conn_info but leaves ndev->hci_dev->conn_info dangling,
causing a use-after-free on subsequent HCI operations.

Clear ndev->hci_dev->conn_info before freeing conn_info.

Fixes: 4aeee6871e8c ("NFC: nci: Add dynamic logical connections support")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 net/nfc/nci/rsp.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/nfc/nci/rsp.c b/net/nfc/nci/rsp.c
index 845d00a3d402..45cab70489bd 100644
--- a/net/nfc/nci/rsp.c
+++ b/net/nfc/nci/rsp.c
@@ -376,6 +376,8 @@ static void nci_core_conn_close_rsp_packet(struct nci_dev *ndev,
 			list_del(&conn_info->list);
 			if (conn_info == ndev->rf_conn_info)
 				ndev->rf_conn_info = NULL;
+			if (ndev->hci_dev && conn_info == ndev->hci_dev->conn_info)
+				ndev->hci_dev->conn_info = NULL;
 			devm_kfree(&ndev->nfc_dev->dev, conn_info->dest_params);
 			devm_kfree(&ndev->nfc_dev->dev, conn_info);
 		}
-- 
2.25.1


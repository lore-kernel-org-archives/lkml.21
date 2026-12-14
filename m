Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246477;
	b=GjEoEq5GolxEY2eGaUcXolKgQEfIdan3EbbfWQ9wDsPV/aobkz2WGzpfFn8YK52JfSwy
	 bDsxzZOeKYVrURmHHQ9fdHQ4MTM5rIT478wZ3Dnq+CvfCvG9tH1QLwrZArpRikvjAa8IM
	 1L1gFhTwv0QUuxnWQN9OS0lrlIlsPTIbPYdyyjM9McMRE+8hqwV5ph3HgkjkvEAOK2a9r
	 h+hnHakT3FaZL3ALUN9P4aqG7cuNc02hZu2d7dl+uzUJuBwbvgmi04sK9IRSGt/oRWgxM
	 2rDoVM1ajQPJJbYPF9zOCQh/nsNurqnfCFlucDCOFAcxh0byNZRp0Rpa/tPn95udU8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=v9tBWk31NsWOxK2D2OfhIzQbnX24Tqmz0BjIOFWPqpk=;
	b=RVpRH3FbfN7X1jgyPST4fjQzJ/2THLjgX8ge02QW2vBrPUgbPnhYgurCNX4qedvdYyPJ
	 EfKSwnD2WO25GmuyKeP1WmtYx7swCGryTQx+FDeezJkEaJcNW0ArlAxM0j/KNQSokueYL
	 ax814m3voDjkZHaFqVcbrZeWEVudwpjm1U7Ow0mmFlDECLzfrfKPkRFVgL7svL+nz8FOd
	 u0ck9yLggccWKGMb4UAJRzauZI1AhrbYz3UtONEoPlyVNHMmnZoX/JkkB66xedg8S3zNl
	 912UM1EsrXd6TLyRhxqzHJRuJcYIRo8CEpwCpS8RBAJBjbMqHguLW33U5yPOqsoFmyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SJhiw/Lh";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D763606A334
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D763606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SJhiw/Lh
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-387486ad5abso5964311eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797246476; x=1797851276; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v9tBWk31NsWOxK2D2OfhIzQbnX24Tqmz0BjIOFWPqpk=;
        b=SJhiw/LhxvRKYf/8nWtrPMZOS2OWrIfasOrPQq5tNinq0I6y4VyxxX5lJJrwfxTK4Y
         c4FbiDAuHnXVyzu5SDWhMCNIKFu0a+6FjVIYC+levecLTNULAP1aHwHZLGmjN89i2sE7
         ZU87/E7Y9GPD3XJx/sjMavwSg/I/dF6sobSYyy/d2t+6hxi2XGuP1mac2Dy3W70y0SfW
         QJummREH4oDyrKSedql9V+ZQsjCw7qf2nCjhMXnZJVLZMefrCJVhPHt1ROKbPt5gGRQK
         lwV9IJG8b7j5vHlmO51YcXXBJ2JcPSKfBe3+133BEYzW732vZRym18DULzcJTvrEERv8
         PDOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246476; x=1797851276;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v9tBWk31NsWOxK2D2OfhIzQbnX24Tqmz0BjIOFWPqpk=;
        b=iXwylm4yBbhGlYTIDa5VSV54rCw4Vx2rzb9GQ7RpC8Njg9wGmQAAdK5hoZit8TKywM
         BUqfr8RSONhPbq0WSclv+OFUgY7Y8vMBmvXOyRS0LzBIJiR1Oo0fGLsICU0GWly0A20f
         zkQdPphsp2Tq3btjAHwqCh5HHYV+c0EOKIwuzuI3Ctc0aO7wAQYvviillCpEHYEjtMMr
         m2p0IZbo+PlLgz6angBwTR8dnjW3x7+xq9Tm0D94K9x2GxU6BjJV0MwT1Ee5k6ra/JKP
         pM8hSilKHRePiO6mEsQpcl1bD/vKJ49NNPAQUtm9lRFnbIJ54oY8RQZdt4iAvV/p3TrL
         aoAg==
X-Gm-Message-State: AB4q+uHicDvHKZ3vNWOrPPmaY/uEnbnXob/mHlEAF8dnnYaAzcWOmbZo
	zfD5wAvfZbGQEWOkAPknATxtYs40UqSp7hJPeLBiNmEKsfDaipa7ZmA8
X-Gm-Gg: AZFdTZdggMGsSPdN3BsG+64jeR8G4XE6zXtc5rtVtvGCssd9+PurF2ZNNYOhwJGjq3S
	w3If0GgsBdRzRSNUO8j+5g9aB5jHp5A23afwDnoQiNSN92C8+hrcRu2YAf1iT1wceX3WKqYiRUV
	xd6bNCI00R01yVVC9+NfFhC3/0BM6ufunlGy4eHNsXBHi2ENHx7/gfVZ3dxg/KdKQEJ/+RGNqLX
	MJ0J/VPpAUNMO5Hegon2DszKTX0Q+S23qZBUam+bNI+M65lJGvlmZFYwxdWKCKziliZzvr76+ZV
	EiMsmRUd6XmAAHfwBGcpadpgH63IlFq5xTkbYzIkMUlF3QGCohIfRDaJOE51gG2SIPosj4DxcqA
	MlIu7Qmz8DUtMUOTbDN3u7ebL5V9Koo0NgcpPreOyjbDOzwzcQmXnhqJ569FfTadrMvnQ7Q4+e6
	WaIWL+44BOpslfsca1LUFOjpyiqNfnQdrb3QDCCopb8GM2cB0pQ6+Cigo6fu5+nxlHgEhaq5h2l
	NbKZ52CicnGm/ei7yfSZJadJDio7WzGIJ9AMbWEOigJw+tRkdczq4T0UVxak7EZ5CFiYcNLwGoG
	G9SgLby/yED63efj7jkK4prn
X-Received: by 2002:a05:7301:6588:b0:386:aff0:6109 with SMTP id 5a478bee46e88-389f623a13bmr8959339eec.2.1797246475605;
        Mon, 14 Dec 2026 03:07:55 -0800 (PST)
Received: from nixos ([103.176.18.218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm31022613eec.19.2026.12.14.03.07.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:07:55 -0800 (PST)
From: Samir Alam <imlunex2011@gmail.com>
To: Dave Penkler <dpenkler@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org,
	Samir Alam <imlunex2011@gmail.com>
Subject: [PATCH v2] gpib: nec7210: honor timeout in nec7210_parallel_poll()
Date: Mon, 14 Dec 2026 17:07:48 +0600
Message-ID: <20261214110748.2081153-1-imlunex2011@gmail.com>
X-Mailer: git-send-email 2.54.0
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

ibrpp() starts the board watchdog timer via os_start_timer() before
calling parallel_poll(), but nec7210_parallel_poll() waits only for
COMMAND_READY_BN and never checks TIMO_NUM. When the interrupt does not
arrive, the wait is unbounded and the configured timeout is ignored.

Wake up on TIMO_NUM and return -ETIMEDOUT when set, matching
nec7210_command() and pio_read().

Signed-off-by: Samir Alam <imlunex2011@gmail.com>
---
Changes in v2:
- Use full name matching From and Signed-off-by headers.

 drivers/gpib/nec7210/nec7210.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/gpib/nec7210/nec7210.c b/drivers/gpib/nec7210/nec7210.c
index f15d38dfa4..934cb59147 100644
--- a/drivers/gpib/nec7210/nec7210.c
+++ b/drivers/gpib/nec7210/nec7210.c
@@ -52,12 +52,15 @@ int nec7210_parallel_poll(struct gpib_board *board, struct nec7210_priv *priv, u
 
 	// execute parallel poll
 	write_byte(priv, AUX_EPP, AUXMR);
-	// wait for result FIXME: support timeouts
-	ret = wait_event_interruptible(board->wait, test_bit(COMMAND_READY_BN, &priv->state));
+	ret = wait_event_interruptible(board->wait,
+				       test_bit(COMMAND_READY_BN, &priv->state) ||
+				       test_bit(TIMO_NUM, &board->status));
 	if (ret) {
 		dev_dbg(board->gpib_dev, "gpib: parallel poll interrupted\n");
 		return -ERESTARTSYS;
 	}
+	if (test_bit(TIMO_NUM, &board->status))
+		return -ETIMEDOUT;
 	*result = read_byte(priv, CPTR);
 
 	return 0;
-- 
2.54.0


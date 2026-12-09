Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799213;
	b=N/lpsYQiuEoMpvjJPSn280HEeUpyHt1zHhL2K7X73qfObwRjjyZNEtDx8/jfJGiDmQBK
	 g54zVzs1gYjowKx6HzZjofC+J36o5NsvNlk9j7h5KD3z4R2SgGbnTt3VtiGXze+zP4ixn
	 aI+muNGvz6qw81JDY4wrKbKUQANYmkJq9oLD8xoUh/labKshFMwDmVJ7yhBY0FQVbMT14
	 0WJVe43xd2BTp1zaG3qY7yHjZSq1YG0kA9OyF6aQgvg23XVn6gpTDWssR5YBcz/ybUGNI
	 fvOf4Yybxvql3a9vzQoe8KxUlGwWl/xpwAuzqzcnYRi4RSZcpBR7BGS6739vxC04uPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lrDnlS8nMBmfE0Q1kZ71EcRH0+ibUkZEc1hzfMWiLnI=;
	b=LGYR/RLy7dEkqtw20qPnQRioGmBYU2X+2qtQtEbldDTPs92Ovdasp0Z8Sfvo1C17oS5/
	 1OQ+qzUkW3ulSQWkRdkfQ6VqHPUCGiKLA4jVy1jPRFqNre7zaaoy3hOB5QWdJ9jR3YNfe
	 VFeugjb8cATKGlq74QfpV30J6sHZIRtHur9p35w5aIh1NXAFzc+MitNSSCYjcE/ZXuwXb
	 ZaUI6FCCNFJtv03nc6QQnV3xBoIzdWwsib8US2zAWWhhxN80X6Hc0dIATcvpwWahSnN7+
	 K+6uFykH3NuEZy23J1Z6bxbvzJ+y5dX+iC5IvD6lXyxF99k5MJL6nY9Kid00Ky7MSUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M1DLcU2H;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D2AB606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 06:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D2AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M1DLcU2H
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-170135e43c7so919482c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 22:53:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796799212; x=1797404012; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lrDnlS8nMBmfE0Q1kZ71EcRH0+ibUkZEc1hzfMWiLnI=;
        b=M1DLcU2HsFOtbS9SzfacpqulfUVaJutRcN4ZTTcoyppsojd9WOj1J9shzOYarq0FBm
         26awp4u58WxNqcF+PTdZJfkIVEFuxpjc8jvk3jl/IZNvjevoWLRIkUsiAl+ZuA+Wdsw2
         2BXX+1lQEksyDSmVpA4yWsuHDPjLtiUOLN9zRb8aHQDElDJI+JwUiTbBW72687CTARpK
         nQLhBJ8mVbu/5cznaXQ9joXpezITH0aXswpmyvy8AqsLNHl6Zs6NYlOTm5Q50q0PDpAt
         B4XUvazvjr8VQln91Xdb1uS2xALAtLhI/SeRIUhj6+5lj09/3GJEQ7IbrUHC+ZtHMigV
         U3JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799212; x=1797404012;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lrDnlS8nMBmfE0Q1kZ71EcRH0+ibUkZEc1hzfMWiLnI=;
        b=y7nF1+400TIgUj9RkN4573vuZELWWE8yhmd5blDQMk9dqHNSDGVAdRtsEBf7HdS711
         S7LbD0JOQm6NlIt6a4dVfefoHcLaAATr82BktQG6pnMKtcJw7TcZEMPFtqKNXtdhUMLA
         8DtSCQzl5LNND/IT248fK2O4OxX6FfXbUwJFauMQOknTxfyZGjyDeaycxICmtR6ude5a
         Lu/rj0+U6SM5drLS4yJSxnVjB6wO0e/ClZTiQKceH6cU5LW0u2n4F3IW8EiBEZEtMytF
         Cnr7PLVw6UdxAC0n26ZVwI1LAAgdSaOR+Z7ADByWvqZh0bhnGzy3GGERpFruuPM+xGfN
         Pr3w==
X-Forwarded-Encrypted: i=1; AL+hErE3QYeWr+PEoNNr3aBWjFe8FObW8VgzrGSNSUr7NiFK6xQ/3ARdKhQ0Bx+6iRhFGMtpCmnR2zuM23hpshk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KBu4CihpIohKW/iTHVbn5xtftokiPYvZLUhmXdBqP3SBnBpg2
	Wv+hkAA+MTAfZ/QmMNTOkumQcsCOWubLdCWuTxQ16nhECzIbTL3nTOmk
X-Gm-Gg: AZFdTZdixD5vRDbStZV2Y7mvUx/BBsjFZXbIKXT6+BTUrjOb1zKBaOMSSGxY6ceF9v0
	vZPwbyr52aMCTcdGbb7PO2SmVmgmehibfrD4VArqhZfUMV+KUt1AnE4gmqwYhWTK/FGmPa+7X5D
	1ZtWDF6nXNkf8ymkoFSHon0UkEuUzt3qiJzY699uHBqpZSxocn232SGwctMbkc835FrFKN+84Ef
	nqtDBkYyYLNbUUsz8o8G6w+c/O/MhtHFYvkVHQl9ow9SFOXzKRDUVdqdjDdP+YFCAdwEwfNTu3z
	wFVqTNvf9d33G94r89X478CU9ZARMRzcytUUTDltuMhkJWZOYgKozdqE29aKol4KEaRa1sqMVpp
	8gC54gbYhKwZcoJ9mZwhHRSTAo5OleTFL+ZbQq7RLrR8ZnXCaXywHt/gSd8iCYxC9uJfX/WVbt+
	YljyJeeCXb+/HiXjGW+wV5yV++2RSD4Vj50iU4EaLlwMbp89Nl9Eb5B29+8s9AmV3cyEvHd/SNa
	ybaXcCAMcwocpJ3VmpwmThhNEuCw7muwM3ayobbYiJDJYIBnN2oQ0Pbbg4xC0UtX9jVRnyA2mDC
	ic4s2Y+ylFvxyLTZvbrS5lCIwFRhqhrP3Y0nk+04Ew==
X-Received: by 2002:a05:701b:4508:10b0:1a7:216d:157c with SMTP id a92af1059eb24-1b5fe887033mr1346732c88.34.1796799212243;
        Tue, 08 Dec 2026 22:53:32 -0800 (PST)
Received: from 10-86-26-218.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6ad149sm4681211c88.14.2026.12.08.22.53.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:53:31 -0800 (PST)
From: Gokul K <gokul02k@gmail.com>
To: Ashish Kalra <ashish.kalra@amd.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	John Allen <john.allen@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>,
	David Rientjes <rientjes@google.com>,
	Peter Gonda <pgonda@google.com>,
	Jacky Li <jackyli@google.com>,
	Atish Patra <atishp@meta.com>,
	linux-kernel@vger.kernel.org,
	Tom Lendacky <tom.lendacky@amd.com>
Subject: [PATCH v3] crypto: ccp - Do not hand a short INIT_EX file to the firmware
Date: Wed,  9 Dec 2026 12:23:17 +0530
Message-ID: <20261209065317.151360-1-gokul02k@gmail.com>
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

sev_read_init_ex_file() reads the INIT_EX non-volatile data from
init_ex_path into sev_init_ex_buffer. When the read returns anything
other than NV_LENGTH it logs the fact and returns 0, and whatever was
read is passed to the firmware by INIT_EX.

That is deliberate since commit d8da2da21fdb ("crypto: ccp - Initialize
PSP when reading psp data file failed"): the firmware is expected to
reject invalid contents with SEV_RET_SECURE_DATA_INVALID, and
__sev_platform_init_locked() then retries the init, which resets the
non-volatile state.

A short read is already known to be invalid, so do not depend on the
firmware noticing. Zero the buffer instead, which is what INIT_EX is
given when the file does not exist. That takes the same reset-and-retry
path, so nothing changes for a file the firmware would have rejected.

This is hardening rather than a fix for an observed failure. It came out
of looking at the INIT_EX failure reported by Sean Christopherson [1],
which it does not address: an interrupted write leaves a full-length
file, and a length check cannot tell that from a valid one.

Link: https://lore.kernel.org/all/abSWm4wyY91I4zf8@google.com/ [1]
Tested-by: Tom Lendacky <tom.lendacky@amd.com>
Signed-off-by: Gokul K <gokul02k@gmail.com>
---
Changes in v3, all from Jacky Li's review of v2:
- No Fixes: tag. Passing the contents through is what d8da2da21fdb
  intended, with the firmware's integrity check and the retry in
  __sev_platform_init_locked() resetting invalid state. The changelog
  now describes that instead of calling the behavior wrong.
- Link: instead of Closes:, and no Reported-by:, since this does not fix
  Sean's report.
- The code is unchanged from v2, so Tom's Tested-by is kept.

Changes in v2:
- Fixes: named d8da2da21fdb instead of 3d725965f836 (sashiko-bot).
- Shortened the comment as Tom suggested.

v2: https://lore.kernel.org/all/20261201052947.2306233-1-gokul02k@gmail.com/
v1: https://lore.kernel.org/all/20261126092001.2099312-1-gokul02k@gmail.com/

Since this changes no outcome for a file the firmware rejects, I am fine
with it being dropped if it is not wanted as hardening.

Tom Lendacky tested v1.  I built this at W=1 with
CONFIG_CRYPTO_DEV_SP_PSP=y, and confirmed sev-dev.o is not built with
it =n.

Not covered: the write side.  sev_write_init_ex_file() opens the file
without O_TRUNC, so an interrupted write leaves a full-length file with
a new head and a stale tail, which passes this length check.

 drivers/crypto/ccp/sev-dev.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/crypto/ccp/sev-dev.c b/drivers/crypto/ccp/sev-dev.c
index f833cb7e4da3..e3554449c477 100644
--- a/drivers/crypto/ccp/sev-dev.c
+++ b/drivers/crypto/ccp/sev-dev.c
@@ -302,14 +302,22 @@ static int sev_read_init_ex_file(void)
 	}
 
 	nread = kernel_read(fp, sev_init_ex_buffer, NV_LENGTH, NULL);
+	filp_close(fp, NULL);
+
 	if (nread != NV_LENGTH) {
 		dev_info(sev->dev,
 			"SEV: could not read %u bytes to non volatile memory area, ret %ld\n",
 			NV_LENGTH, nread);
+		/*
+		 * A full file wasn't read, resulting in a buffer containing
+		 * invalid state, so let INIT_EX start with a zeroed buffer,
+		 * similar to when the file doesn't exist.
+		 */
+		memset(sev_init_ex_buffer, 0, NV_LENGTH);
+		return 0;
 	}
 
 	dev_dbg(sev->dev, "SEV: read %ld bytes from NV file\n", nread);
-	filp_close(fp, NULL);
 
 	return 0;
 }
-- 
2.54.0



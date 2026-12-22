Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976318;
	b=oALcBUdPpZMwJch6vfm80dxLupM73ckd6mB5Hf9VD5ZDOg7d9iIirzmfmrRxERaN/ibO
	 z90QsqE3qLTO/tLsfigrDb3Sssz00A18jQljdMsQrvz7i5UByJBix8J67d6dWubSfnGqI
	 CAVvqMQtnt1K2zMQGi0TBFplCEvGl4B0tUL75BJF9ImK+8uAIpnSXtaGSKrTL5bSmY6BQ
	 QjchfB8PQ3MVgfA3YAj+rYh/EdLOR7ubIiXzRIeaU8TtaYIKb/gfplsW8EAMFZUXpv4Hb
	 EC0e/ifnG/ohUTTagRhATh4kydnrp5qpT8Y4kNW0VzDYhf+FRQatGqTaZcSw0bhTy+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cJ5FNEkEdotO1K6XXtH4jjr6+lhVqpHUrqJpszjKQ4o=;
	b=S/qaxj53Y+PsTc0xpgr1LPwvYRd1w+nfdgXbNlkjvVoH4xvxahrDT9kuKLXggvi7If6Y
	 4hvJMOK4+R7J+/Vinx3N56BO8fC1oM8WLCjSp4h1iuyZHmaPn36gcuVljPMI2r5DlBFqv
	 Dn9LaFFwOcyg9lGVl/ulm+Kfu+zO8Mw0Je8CmSMIe6SFSmeXxPJ1kuBOmKiTxnDNQ16d3
	 p2SFKdkS2tl+1hoJpAszD2HmB9xK1erZzGZZdk0c8hpZjd14rKMXNoekjpcX+8AF4fMBV
	 sZt5L11Dj0nOGvDGuxP2d/KBud4vcbnV6q6D9uPKtK5ZwZw6JqtUCiMvJzWQxmBsV7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DofN6JFj;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF767606A68B
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:51:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF767606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DofN6JFj
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8668ee26fc7so354725a34.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:51:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797976317; x=1798581117; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cJ5FNEkEdotO1K6XXtH4jjr6+lhVqpHUrqJpszjKQ4o=;
        b=DofN6JFjv6eb25GdTtLHqSvkENUH0PTcDxT+j47m/j4BezKgG74zVrzslQnLSVkhIi
         bxKOLXEoiBJSx6ND71TUoaa6wZEpgoT+OYXFPBoA/ReDQU1wEY6jNWp8CNO+C7Nq9DT9
         yw5srKbrP1pbLZNBpu0+JZIrj+m1aDSwTIM2zPbPteCYuLh6Z02rYhksdexhW6701jHP
         UfBen/YqR7AIdHJfic4tpL08ZXQvzKcreJgyB2Mdjla1v45Y8ySfXiqs0zyXPsevc/wX
         oVUmimTIWqsJATOJwDVU5rMtm7Mf4jOb0ktbFHx4z7BxpT12HYuIv4M2rfCfYmqBx+OA
         VDGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976317; x=1798581117;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cJ5FNEkEdotO1K6XXtH4jjr6+lhVqpHUrqJpszjKQ4o=;
        b=d865q0X/1X02LW7MdcFaoFmUJF8NtIVVvp1+Xf71UTkYQlIvEl2DlTdY948gUvfdAs
         i84qBtm6tX6QU6KwW9CAnKLyebLxdT/vmy73Yjm6jnGUPQVS9k9zBL1wF2WGzaQNPhaG
         w9Pz0NMFgYgLhgM5WD36JgwnUzsKHshLhkJmb9/LQZ2Eb747glpBTi5kUWkop0NO2+7E
         QVowxrC3xbqTED6ENnEogDJUysp6NvlHxUz3K9aSwapFJrBsmB43pgmQjbvao/hs/ggo
         kBsxcFgw5K5opcqDVeTl7SQqegrYDA2TJIYsdUTZ646ziopWgosJlXeO00zZy17LGXUv
         n1MQ==
X-Forwarded-Encrypted: i=1; AL+hErEBBeALumbm5Sj5R/5yKNT+hyGK7NNZdJuSgSNRajd5nodL0/90w2y+751pr4km5KpTDk2qcPe0jn6/mx8=@vger.kernel.org
X-Gm-Message-State: AB4q+uErIjrw/UooCOf30wGjFw55atCEr4zXML+15LZf/+YZOQqhKC/0
	Rmy8EqiyrJ3A2euPP4rbBxmhE5x8yhAHuZij1awX8gjiNH8cZYuaIjFE
X-Gm-Gg: AZFdTZdlh4zgevVqIwUljD49XskhYvBaNngig0nQYfDLy9fDMSdFe2udvtd9OOcdsMw
	f1SA7f7W9K/iM35wOuaoca3tHt0T+G+GVaDO7OLXUkFwiNoWw/3CEXvtOjcdhL+mdypp8Fyp5Jf
	qTpbElaDapYBnW1KhN5yRUIR7ByxPFXACZiO0yjNvu4j4mKLZ6exZdxykNmi/rFsoDyO5I1+NLA
	jutLWM+A5ve6VquSEl81giUJ1QNnxIC+vECVFuHnoRKUO5wrZNH6Y8bODIzxQAg8M4STk6uixVa
	5H0SsnsuTb+YRMag1eZW/jNjvfNto2TTxBC/QEmSmECKiUSY9EpNtI1+kLw80E/Nwb44JqdNvtE
	DYLtflUTbMdYxLlwc0dhiM8jfQvb/H0hXFWK6D31DH7zBe2baGKGL3eUJLKDU9m003hMCYHE65y
	PUaEtfhiRvTabjkr+8uwFs2okhTPg1Y/5qg3W9IVQ4YbljKk6/YPjUypqL1HNonkdYVAi3Fi8Z4
	rHhNVMUCAugD2s6CHZv9xHhkWv9trOVkl8h6EAbZP3OP8fnAQKrpQvJr3No5pOK1zYo1q5IP1EH
	+LpPFo5spYm6oQzfvBPe5bCPFvhh8XkpxGEhHRzQ30OpFxO0+LGc9CSom3rM3eC+kpcGHgPyUT8
	Zj8/jwzfZz274ImfMnEIVwpPkUTphmlyj1rM+NSQ=
X-Received: by 2002:a05:6820:3385:20b0:716:bbb5:feb with SMTP id 006d021491bc7-73abd9e1011mr2393994eaf.7.1797976316648;
        Tue, 22 Dec 2026 13:51:56 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b79ebdbsm9879068a34.9.2026.12.22.13.51.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:51:56 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Ayala Beker <ayala.beker@intel.com>,
	Shahar Tzarfati <shahar.tzarfati@intel.com>,
	Ally Heev <allyheev@gmail.com>,
	Daniel Gabay <daniel.gabay@intel.com>,
	Benjamin Berg <benjamin.berg@intel.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless] wifi: iwlwifi: mld: clear resuming flag if resume alloc fails
Date: Tue, 22 Dec 2026 21:51:53 +0000
Message-ID: <20261222215153.2691465-1-bailuyao1997@gmail.com>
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

iwl_mld_wowlan_resume() sets mld->fw_status.resuming before it
allocates resume_data.wowlan_status. If that allocation fails, the
function returns -ENOMEM directly, skipping the out label that clears
the flag again.

Nothing else clears fw_status.resuming, so until iwl_mld_wowlan_resume()
runs again, iwl_mld_add_key_to_fw() and iwl_mld_remove_key_from_fw()
return early without sending SEC_KEY_CMD, and keys installed or removed
by mac80211 never reach the firmware. The direct return also skips the
err path, so in_hw_restart is not set and mac80211 is not asked to
restart the device as it is for the other resume failures.

Jump to the err label instead, like the other failures in this
function.

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Tested in QEMU with a test module that registers a mac80211 device with
the driver's private data and a software transport, and calls
iwl_mld_resume() with the allocation of wowlan_status made to fail.
Without this patch fw_status.resuming stays set, and a following key
removal and key addition return 0 without a command reaching the
transport. With it the flag is cleared and both commands are sent. The
iwlwifi KUnit suites pass before and after.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: 8580be27e2cd ("wifi: iwlwifi: mld: don't remove all keys in mcast rekey")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/d3.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

The fix, this changelog and the test code were drafted with an AI coding
assistant and checked by a separate AI review pass; I reviewed the
analysis and the change before sending. The test code is not part of
this patch; I can send it if that is useful.

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/d3.c b/drivers/net/wireless/intel/iwlwifi/mld/d3.c
index ce959363f62c..28dbaad29701 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/d3.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/d3.c
@@ -2281,7 +2281,7 @@ int iwl_mld_wowlan_resume(struct iwl_mld *mld)
 
 	resume_data.wowlan_status = kzalloc_obj(*resume_data.wowlan_status);
 	if (!resume_data.wowlan_status)
-		return -ENOMEM;
+		goto err;
 
 	if (mld->netdetect)
 		resume_data.notifs_expected |= IWL_D3_ND_MATCH_INFO;

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0


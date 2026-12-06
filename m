Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569723;
	b=hjFrGqrac93NPmn2WLXpUaPSfVckpT0kNZ141dD94+n4b+kLSkZ9UzJDoyX/QxYfymAg
	 sjmWXe0H9WZ7juVzpxI7g0rxU/KBAaVrVHtkqcKB3UdntTkyl2CIFEX4DiGetVtO2BIhQ
	 zm8sNh+NWLbhbqtENO8p53h5ntYQVW9m8RGvvgpy4BLoPrXBCy8QqVyKbFjxEDE7Cgf0u
	 uJBlU+BmOLrSTFjn45yeKN3w2NSQdIoHVc+XbMbueFJXW9BLiqsOcg20LD/gMBHCMntzF
	 v4WqdmFNvLwGKTSDRL6+tgpGj4QG00yi1DFlDHAYlEHcVB58yPNhM0ovbSQ5PlrYuag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tSqrlT6UTMli/3CVPRzBPvCrBhqgjNMzD575C84R944=;
	b=TmUlwnIpNrb5dGdQiVT0sf7fg/7BTP4w5d1wxeKtHlSdS5RFw9Qfxf56XeO4aYt1tmS6
	 s4m8CDkm6VOuA2C62er4EdUAL0VB2qTtv7m120QZcjA5WTQSZR9OTx+aP9vC5+gX9hO8T
	 xY/UVFemJ/O33aHLm6DS3+VlGwHgZDmd5mfR2JVgem4mpvAP2s0l4NUVDV/U011iii0/A
	 kTZIkwrAKmNKqsx/lsuNHNd8XQISJu/kz00XHBePFaz6rSAWdC12BxDVAtgOE6wHBblWp
	 /jNly6gLmhHNGAR6oxUeTHnrm/vgMPx+/E+hWj+JSweuIUp0T1cHqrU/StIxcpR5tUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BgqrA7qQ;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7783606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 15:08:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7783606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BgqrA7qQ
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-15ea896ddc8so3279764c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 07:08:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569722; x=1797174522; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tSqrlT6UTMli/3CVPRzBPvCrBhqgjNMzD575C84R944=;
        b=BgqrA7qQiQCkmya3GXzCs2SC+HZ8hY/S1KSONbrtSTDO1CaTj7GI/c5XU4EIi7I6EZ
         t7YVAoe0whrEQ+60x2XbuxfYgPC8xlDCpGdgzwgVZi12NCDu45uHn53rQhRgZKcjhogx
         o6afOSc7STM1uQlbaN1l/MxR2GHRdtM6lU8/vzYP2PtLg/Zrw70iC6AKfh4/veLl7Wo3
         CSZdAOVoDlnQSI+3HbWkbh8zT8db8Q5/L0Zoq5RWKKyEK5iwt8nxey37vUchlSrBLBpr
         Eva8vyVQSdC6/BXju7QvpLyW1GjQz4ZvsY8GRY0zAjYLYGSRXr/6HQXmdJB+8OVpnKDN
         aTag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569722; x=1797174522;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tSqrlT6UTMli/3CVPRzBPvCrBhqgjNMzD575C84R944=;
        b=PoB2XZqD9lMoLf2gHIxuiEWOgiQty1aLxuO1zEPt+wlg5J/holumgqxUs7q2MV4I+5
         /0OOjecfBNAhhUdanguwM0OTSEADMy1847YE8JCjvAXQG+3FLLdEFzqIIYMdrSOPYSi3
         jfKhj9A4bVNe8YCZMZe3aymB/cYKlcH4xpZkSfTHg2fpGkTPkHk3Ss7dqcZdgl6bfNq7
         7+MG887y72CWz5T90NE9J0zMALTIBUsQnY6ecBOKNr2l3u+vlPsuAkYCSOIn8h6kgbsg
         ozx6+xvs1lhSanCYT6k4+E9ypzDZ2nQ70GX4QKyXPQwQyyAwm9712tAhXM3VJG6LVSQK
         rj+A==
X-Forwarded-Encrypted: i=1; AL+hErEuAbnbYaJBIMfq2zNlQFdbiaSf2vIfQig9tD4adFxzqKnuYY41DG/GILwsyKZunkmTfrzbeu30PvWwyII=@vger.kernel.org
X-Gm-Message-State: APuU4Z+pnVzJfC8n8LHFV63pbW8/mgyutUAmz7Y4cncW9l8RtEDIF2az
	ZltueK3cZf1M3VCQbHbifwygeAHaqExusiprcRgkp5vTxboJbQvwymoc
X-Gm-Gg: AZFdTZduFLGPw3loRQIckVNpM9JAluprSE19keQV/otJFe9imUVkVlIHDGDfG6VZJu7
	WNAI4pQGMRYARuFbSSEoaKb+i1xBzVydPK4KKvf554bOl5ln8Yk3EoPNOgTq5tFCol49acdja4i
	vi+C+eVUNVqpyMGTAJO66ZK5DR6cydI/CEb1l5s8lMvyr10qyX2zOx3f9RQo/3aX5GLtUMM1Ub2
	ZF3OwBPUCmr/g0DuAImzYbiJNcpjcWOKf3RXrh1b22ybd4k2g2UabNVEXKq02XrlFuyWjLiaNzQ
	HV/+HMFX3yW4cOoQyfM/NhBTUVEIV7Ui7dQz3RqUC9nIIYiScri9Fwx8uiZCNVNMWKkSEkJauEK
	CfZd68CxE4PpFFY+wZeUBCbn9EYaMsAhzDtfAoFLyivUuMGuWCRUNOXYK95uW+VhAGeqkArEuHn
	SLNozsP/Jv4Qc/0mmY9d2EkMCL7wuHAc6hURDBDzc6kv+I2CgBJYNdXmxCd08iUTFIP14u3hCuu
	gvLMPXAI9XXAoXZsPS2U8ipWTOTHRCaQFAjelSCkvpimXpr4FBXSq04sVN+G2LpMIbKJzmf+HwK
	gJIEe6o0Z+2SxFpUcKH5zWlvFNpVzw/fJow71L7OAfkG3shpsbc8hKl7L+0IBnsA/o5kjWmgSMH
	ChZ8TqmSTWwAD9ND3Wd6opXKMlBpqhIslf8EB1U9EocgL5MiYFVGeiI3U
X-Received: by 2002:a05:7022:f315:b0:1b5:b713:73c6 with SMTP id a92af1059eb24-1b5d70d7649mr6593530c88.17.1796569721723;
        Sun, 06 Dec 2026 07:08:41 -0800 (PST)
Received: from bass-virtual-machine.. ([23.154.84.147])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm26598298c88.9.2026.12.06.07.08.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:08:41 -0800 (PST)
From: Gui-Dong Han <hanguidong02@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Gui-Dong Han <hanguidong02@gmail.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jia-Ju Bai <baijiaju1990@gmail.com>
Subject: [PATCH v2 0/2] Input: cyapa - fix PIP wake handling and command-state races
Date: Sun,  6 Dec 2026 23:08:34 +0800
Message-Id: <20261206150836.1589315-1-hanguidong02@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Following Dmitry's feedback on v1 [1], I reworked PIP command-state
synchronization to replace atomic_t cmd_issued with a boolean protected
by a dedicated cmd_state_lock mutex.

While auditing the locking paths, I found that cyapa_pip_event_process()
calls pm_runtime_get_sync() on wake events drained by
cyapa_empty_pip_output_data(). Besides allowing Gen5 runtime PM
callbacks to block on their own transition, introducing cmd_state_lock
first would create a three-way deadlock when an IRQ-mode command races
with runtime suspend:

  Command sender         IRQ thread               Runtime PM
  --------------         ----------               ----------
  mutex_lock(&cmd_lock)
  send irq_mode command
                                                  RPM_SUSPENDING
                                                  cyapa_runtime_suspend()
                                                    set runtime PM stage
                                                    mutex_lock(&cmd_lock)
                         mutex_lock(&cmd_state_lock)
                         read non-response packet
                         cyapa_empty_pip_output_data()
                           cyapa_pip_event_process()
                             pm_runtime_get_sync()
                               [waits RPM_SUSPENDING]
  timeout / teardown:
  mutex_lock(&cmd_state_lock)

Patch 1 switches wake-event handling in cyapa_pip_event_process() to
asynchronous runtime PM first, and Patch 2 introduces cmd_state_lock.

Changes in v2:
- Replace the v1 memory barriers [2] with cmd_state_lock and a boolean
  cmd_issued flag as suggested by Dmitry [1].
- Add Patch 1 to avoid synchronous runtime PM in the drain path.

[1] https://lore.kernel.org/b416221949886cab1f7c27ad2b5831a0@gmail.com
[2] https://lore.kernel.org/20261130031927.557229-1-hanguidong02@gmail.com

Gui-Dong Han (2):
  Input: cyapa - resume asynchronously on wake events
  Input: cyapa - protect PIP command state with a mutex

 drivers/input/mouse/cyapa.h      |   4 +-
 drivers/input/mouse/cyapa_gen5.c | 122 ++++++++++++++++---------------
 2 files changed, 65 insertions(+), 61 deletions(-)


base-commit: 28a23309c8e40d651faf4cc3cc9b71458a11b987
-- 
2.34.1


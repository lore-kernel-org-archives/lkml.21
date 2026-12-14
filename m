Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237264;
	b=w7JseC2LtMY86/jeWA9XhrrK6G+0ad+8plP3vRZRsSy2NY/HJAuL92evHDjK8gZJD9sP
	 eBcsXA5NbM2UCyjFPCEFwBFa2xsJ4Ff+pf0b6Ps9ZdReE9Cn4RW6P+GvS7k/+EoWb7i9Q
	 AIUdg41bLS6iGtXLftTUjnjm7cMffjiZXYyv3YAEjTqFL43vhDACyiXsCDhMJfw7zRWp+
	 MHwZvwnPwC2KUtehrIluJr5QIvYr+X+v/nB4oUruZVwW1idGo11XdAVQaeDhwx6cTUAzw
	 bhfAJJNecnEPl8Lypy6+CFzc3VxjIp5FotE1JgmO/T02Tr83rE2uUJsaItlRdkVM1rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lr3jwbdVSA9qemSFHjFcyY6nU/bViOp+xbjTZQpOuak=;
	b=rFysAzeBGlIeHehb2Yt4qb9S0wsqkcuQDV5vEMm3ee23oLlnUBraS2i0bZ8sMGtKPO0F
	 xVd4acXq7yQ7lb6w46/DiXsC+8TMs6wRb8UoSzKKxee8pfyTUpvXMrJp/xBvss605TkNa
	 P1I/+dtW2is3n1QY28opUsTj6p0/NPLUBPaUbeW+Bh+CB9mAPAenhixDYigOVVy8r9NA4
	 9sCz2cfoupLFDwMCM43nrFsskeCfiX8/pjqCpnLWFegUbgkF7qDQp2mu+F11BNZboCIIS
	 Hb32GuFIolizkQcP2aPUEEnjOI/q0l1eF6UfsHiGo6iBHV0Y5ngGgz+PsDYy1HnRQQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MybKogLB;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB02606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CB02606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MybKogLB
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3282db206d3so7142410eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237263; x=1797842063; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lr3jwbdVSA9qemSFHjFcyY6nU/bViOp+xbjTZQpOuak=;
        b=MybKogLBvWk+xTGul1n+v7YHpAOZrTNyvBCwQbB2cC4fWzdhzl1JI0bLh7qGvM6LxI
         5TKPKDxQ3GfB4AFKUbT8VmgJLuG4aIBP+K/A8RjOdQ1hO6uMScKKSmzQFO8Gh5cA61Vf
         X0v5rlWbBsX0fj6Jc0yZ1Qz7eLCL52dLXGJZ6F1bJMp/1Y4scAlGU100WBCcrTXsEjTA
         67N4XgUwpEPO2Rh5LZkoEXqCP4tXmMVqld5S02bOqnzTxWiQbpoqKhRi2kG5KQhtoGcp
         k4aKzqAiKGQS529aKwIobS2a3K24AOgb3QiYse0UMSAKtjcmMYvBL6+Iswn7N2KQ/ew9
         E6yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237263; x=1797842063;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lr3jwbdVSA9qemSFHjFcyY6nU/bViOp+xbjTZQpOuak=;
        b=KVl0vY91AgUNDDWgTLaLvSj/XEqUDmrA2o+e1WDsjUrIWiBFQcoFQVXcW0Xj+QsTBw
         aGYm/ncOje9ljRqCAT0IB5oA6mAYXJi07BvZ5jH+l6G/I+7TgRQQOEIw5Jd7Hv3+OvGS
         tGYAF7jWkP1NX2Uqg3NS+IPGzvxA4TUmW44uZQSaZJuigyClhuPjZHK04yocbWEUwdPh
         sH0+zkVefHOEwqD0Nzcc8Phxpi6DQOLaEfnG+FQ47L9MNniPKwxroHaX9Ev50cRLjTvj
         n49VTx7BPbiTj4cKOAx5Kg6SlTDeEn4bDOL029zg7J/UXsOx6tkrZX5KxCOBmanOq8wL
         iOmA==
X-Forwarded-Encrypted: i=1; AL+hErGctzJOR1IEY8+52h7NpVn616CQ4MHYYRZoETrEeocJ79CtmDsavyMXfmgB5/PBLjIbD1uuec/fVNQSfHg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4mM0LJ7nVvnIBhM5m7Nvk+/APExNFK8gHfR4IP0GnAvmsi9Od
	wti1YY5WHo3F+qjf3YgRhWDgxgo0u573Lq3s/74FUDWDzegRfSsRc7VI
X-Gm-Gg: AZFdTZcpMrautWbLCxzfTf4EVSzDK4q48SON+Q/ABj/tRkKCpW6cV1Okd22cOq9V1kn
	/uOoY8OlrPIZyQ0viPpVRaYlnZP9aL/D0Zc22DnGe2SaZUL8EjdMmzFGUlBYgS10ReUbp8dYLZY
	lxeKNI3YmxNO+wKMStdeukpCQTVGSvrsYcTMSILHr1bubHohTeVEhr3VihDIbxmAoHeusfn4tHA
	vODg2+xZFkPJaN+jNlmvyTdbXpvljYXlCYqiXm65LYjkhGFxaG4rd8Z+4c9Mu39JLfbM45vkoIH
	PIh80uWKdfMVgEclttANM9b5/Y61NMlSBKI0pL9K10H/gUTxdgu2VvMiVgRVDCylaYM3PcHPvkc
	TFMrN52yYoTFKZrHDM4MRJq1qN7T8H03zQLUzcarLabbckV0FQVNBnyCh2lsA/KqS3j+yPX6s5C
	f5Z3MuDsFwM7vGJLWO4GF+xuZ1zQmhKra68CqWoUGHjsk15j2znwEGLazFZOkWUUFmAya4Rc7sH
	s+ZoToIdfDJ4DzfsKehrYaJ4uBHdNogaKDqyNqci3VOvSa4Qfl6AzrRGxQTyKH4ZIofsFEJMy7A
	+OnBCZ1VXdG3MkEHM8tGSOl1bQ==
X-Received: by 2002:a05:7300:3b06:b0:387:3032:8cfe with SMTP id 5a478bee46e88-389fc956fccmr6634713eec.25.1797237263138;
        Mon, 14 Dec 2026 00:34:23 -0800 (PST)
Received: from dell.vpn.host.chaitin.net ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aaae1sm29004811eec.10.2026.12.14.00.34.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:34:22 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] platform/x86/amd: pmf: Clear pmf_idev when input registration fails
Date: Mon, 14 Dec 2026 16:34:17 +0800
Message-ID: <20261214083417.3846607-1-0xbeac@gmail.com>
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

In amd_pmf_register_input_device(), dev->pmf_idev is allocated via
devm_input_allocate_device() before input_register_device(dev->pmf_idev)
is called.  When input_register_device() fails, dev->pmf_idev remains
non-NULL and amd_pmf_init_smart_pc() jumps to err, calling
amd_pmf_deinit_smart_pc().

amd_pmf_deinit_smart_pc() checks `if (dev->pmf_idev)` and calls
input_unregister_device() on the unregistered device, triggering a
WARN in input_unregister_device() followed by a null pointer dereference
in device_del():

  WARNING: drivers/input/input.c:2488 at input_unregister_device
  Call Trace:
   amd_pmf_deinit_smart_pc
  Oops: general protection fault
  KASAN: null-ptr-deref in range [0x00000000000000d0-0x00000000000000d7]
  RIP: device_del
  Call Trace:
   __input_unregister_device
   input_unregister_device
   amd_pmf_deinit_smart_pc

Clear dev->pmf_idev to NULL when input_register_device() fails so that
device-managed cleanup frees the allocated input_dev without
amd_pmf_deinit_smart_pc() trying to unregister it.

Fixes: d7186dfd4192 ("platform/x86/amd: pmf: Simplify error flow in amd_pmf_init_smart_pc()")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested with `make W=1 drivers/platform/x86/amd/pmf/tee-if.o` (0 warnings).
  Reproduced the input_unregister_device() WARNING and device_del() null-ptr-deref
  in QEMU/KASAN by failing devres allocation inside input_register_device(),
  and verified 10/10 failure iterations pass cleanly with this fix.
 drivers/platform/x86/amd/pmf/tee-if.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/amd/pmf/tee-if.c b/drivers/platform/x86/amd/pmf/tee-if.c
index 2ed2ea4abeb..7599d088ea5 100644
--- a/drivers/platform/x86/amd/pmf/tee-if.c
+++ b/drivers/platform/x86/amd/pmf/tee-if.c
@@ -477,6 +477,7 @@ static int amd_pmf_register_input_device(struct amd_pmf_dev *dev)
 	err = input_register_device(dev->pmf_idev);
 	if (err) {
 		dev_err(dev->dev, "Failed to register input device: %d\n", err);
+		dev->pmf_idev = NULL;
 		return err;
 	}
 
-- 
2.53.0


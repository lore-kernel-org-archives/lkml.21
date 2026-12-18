Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564529;
	b=5I/sl6ZNCO+C6WY3CQVOVkpYhutlpW9YRIDuDkgguSarBw/kp4VFBe6M5Q9fnUnlci5F
	 wR74bTzeal3phNPGmkSfxxRpx84owjOddnIyusJJlWw0wai0nvXpEMwGMNZGUHlC7aU7r
	 3RGo8frhCSa+wHXImqHraAHPTiCR9/b8c9STquwHBkYgKPWLwwmmLDKc7xbTdffFPs0jR
	 JWout+/wnUV3biLcIhSkI2S11pM9wVwuVbgOdsxjtKOHDvFB52OJAr4KGQqnhDngzd97z
	 VwFu2WnTo9oaOzSxJavj8+JZtuBOvo09LjC/Pz6jj9iHtYHxCs5JzFVuH1KU0ZTgGhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HHDTcmwJpc16hQaxgv3Bngf73+W/v4QBdDj/r0wuj2g=;
	b=FtZ/bOIbVBpWBBS7WUZui6G1E3B45oFiZw0c0oRo0kNBSj9D5ta1OSItVtsICIig8nA6
	 kHZuK2iosZTIFDQeDqXsZwsVNdx8kTiI/LlKwfeoAT84YYDj580k8PN71G/TVH1COi0ZH
	 qq+aMHRlI31RpmlJ+ZxX/XuCLsv5pe+ivPoQof6k1QlboCxK0MGdwrhMNRBWaavwnOzWl
	 QIwNHVtL2W5Qyat7lwPLXnp6vvxGlo/Iq3SgWCrUtx3nZC89NVORsv4ly+z+1qSf64PpG
	 jmvOmbCu1+PZ7CqwemnjQhB745aNHNltxQX+Uyo7fCnR7onUOOoi3GTVGa4RWSRJDSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZY7Q71eO;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A9A606A6A5
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67A9A606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZY7Q71eO
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6c93c3accdaso199308a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:28:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797564528; x=1798169328; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HHDTcmwJpc16hQaxgv3Bngf73+W/v4QBdDj/r0wuj2g=;
        b=ZY7Q71eOw0Wd9VdhWgpCo7Tt71E8NvoI3aruiWlitUn7u+jWwzq8Pgy3YVZHYvpjuX
         q64W+7wEjYUoAfc75rb4A9ChV1zoXI7w4iuOILnRFvNu66Rle5pFzavMrA6alasY2oDB
         ByBxxwOsti86lIoairu52SDLtiOLJ7rdfcZMEmP5K3aR8LV38yM4ag5deW4AC93DKGAf
         M0wOyTe4uX8QpKv53ce4flPe+RlrF05CPufP+T16Qd6BDP4CR4GCfyb969NOEcMM6HT5
         0QXR78t6w9MIQYExjgC0lF2R++L3+P4AtjyTbup08m6YHeegIkKwiHDsiav5E+66sy7p
         pCnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564528; x=1798169328;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HHDTcmwJpc16hQaxgv3Bngf73+W/v4QBdDj/r0wuj2g=;
        b=aZgpO+zoVrkKt+UD2Rh7LkORXtSl2imIxdRDxtS4e9VYXsgg7U2JUYpboeKHYlr6Hs
         KMczbdkijssgMjpeHIvhtPhZWfNuEliNrNEaCL6fnEpJqcUXSw6wlyD5eSqdJ5QtCUtm
         1CvSKKlsg5yjFlgpsAiF5XEBYdYJIUVxxBQj8WBUTb9amscDGiOt0bQGmV4RCbUh/eJc
         yheOsEuF9uS/cjLW+abzLR1KoxEIbAld7/5PbcCcd7pVltOdLGSx45vO9VWkWfRmAkZ2
         p7cUunwA5xInjmYGjidWT2/QoL9sup4PV0zU9KxXppb/HRBC6Meh623qQUEXjVycexvX
         7KcQ==
X-Forwarded-Encrypted: i=1; AL+hErF4chMnjGYmtdkoTeqv156ukgCysaNiTuy4UsPN8jBpAwIG37PQKBPARis/WqMA8/+1yhSD6QjW3lk/8NY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcEQ7Jf1SnG1er2NoYUYodg7ENIk4En3AJ9vSY25V3slaZ0HlO
	h8mYDGiW0qRJjpwxk7D+llpFb48V3W0DBsUXaO++O/5w/e5flc5F2/dq
X-Gm-Gg: AZFdTZcmKkr3TZurIlT2sSaCSSbiqqZpOsoqWu0kFtMySo72dugZa3vnML6KOPE2eEr
	Wy+a53vQ5ZtqDCoGYbw3KAe7RmiPZU7bI/2EqBtPrl3KHB4gBUDNcND7/cKUr0XhoLB5DafDQy1
	l/9slyfsFDvDlfZeTOr4gNTezm+dvDq+5FiRrWFCWZi4JJTcn42lqpWnigo1NcLD9Q6JK18BOhV
	/8xLmEeKZDEUY7kXNpjVF/Ely+EmAZm/d9N3Wbv9LF4ZlRz/uK52wKTD27+wSMkJ+rOYsLbFZ+9
	WI84dnLrR7sJ7vFLnijpB/8fnSck5oilt7OsnfXqLX2BVBSZJjkwxxnpFsxDUPnVtomy9XzFIah
	QKWlAzanu3xPMeBkIzhxycotVoxNI+rb6sP4m9EXwzOTPya/o8FIaVamgoVSkf0K5qK0egm+TrW
	C3NChaJaBRCXPRRGf9vnGTt18dAiQ8PRMYH+Stuqur8AuTGs/cR2jtMoFbCDuKImpFii9BrSErv
	2KeBIhbm3sNmSIiUKBoZ3pYSDqVnr3Sp8/IZjbtGHDUhq2nKvMs4FyEhd2g/z+hhFJZ8ls2+GyB
	BRczmZkNl+OccfH7f1rqHorHwdYJYRmiU05CTFYPPb5mkNDL6vGExRWhYeyFUAOG6inENXv2o8L
	z8vTcJR1x808B9OXBeXZtfzNkfuEvn26Y98JL4lrc82XxaYeWHQ/r1j+a85FGig==
X-Received: by 2002:a05:6402:32e:b0:6b7:834c:ebaf with SMTP id 4fb4d7f45d1cf-6ca9459ab62mr2637235a12.12.1797564527708;
        Thu, 17 Dec 2026 19:28:47 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9b89630bcsm2281186a12.23.2026.12.17.19.28.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:28:47 -0800 (PST)
From: Herman Semenoff <germanaizek0@gmail.com>
X-Google-Original-From: Herman Semenoff <GermanAizek@yandex.ru>
To: netdev@vger.kernel.org,
	manishc@marvell.com,
	rahulv@marvell.com,
	GR-Linux-NIC-Dev@marvell.com
Cc: willemb@google.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-kernel@vger.kernel.org,
	Herman Semenoff <GermanAizek@yandex.ru>
Subject: [PATCH net-next v2 3/6] netxen_nic: inline P3 MMIO doorbell and status register accesses
Date: Fri, 18 Dec 2026 06:29:13 +0300
Message-ID: <20261218032916.44339-4-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218032916.44339-1-GermanAizek@yandex.ru>
References: <20261218032916.44339-1-GermanAizek@yandex.ru>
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

On P3 adapters (such as NX3031), netxen_nic_io_read_2M() and
netxen_nic_io_write_2M() are trivial wrappers around readl()/writel(),
yet NXRDIO()/NXWRIO() dispatched through adapter->io_read/io_write
indirect function pointers on every TX doorbell, RX buffer post, status
consumer update, and IRQ rearm.

Convert NXRDIO() and NXWRIO() into static inline helpers that call
readl()/writel() directly for P3 while preserving the indirect fallback
for P2.

Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
against an OpenWrt 24.10.5 MIR3G (MT7621 MIPS) at 192.168.5.1 (6s):
  Before (Patch 2): PING avg 0.426 ms, RX1 620, RX4 613 Mbps
  After  (Patch 3): PING avg 0.411 ms (max 0.740 ms), TX4 935 Mbps

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 .../net/ethernet/qlogic/netxen/netxen_nic.h   | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic.h b/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
index 3d36d23df0c6..121c6a41ebaf 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
@@ -1688,10 +1688,21 @@ int nx_fw_cmd_set_phy(struct netxen_adapter *adapter, u32 reg, u32 val);
 	(adapter->crb_read(adapter, off))
 #define NXWR32(adapter, off, val) \
 	(adapter->crb_write(adapter, off, val))
-#define NXRDIO(adapter, addr) \
-	(adapter->io_read(adapter, addr))
-#define NXWRIO(adapter, addr, val) \
-	(adapter->io_write(adapter, addr, val))
+static inline u32 NXRDIO(struct netxen_adapter *adapter, void __iomem *addr)
+{
+	if (likely(NX_IS_REVISION_P3(adapter->ahw.revision_id)))
+		return readl(addr);
+	return adapter->io_read(adapter, addr);
+}
+
+static inline void NXWRIO(struct netxen_adapter *adapter, void __iomem *addr,
+			  u32 val)
+{
+	if (likely(NX_IS_REVISION_P3(adapter->ahw.revision_id)))
+		writel(val, addr);
+	else
+		adapter->io_write(adapter, addr, val);
+}
 
 int netxen_pcie_sem_lock(struct netxen_adapter *, int, u32);
 void netxen_pcie_sem_unlock(struct netxen_adapter *, int);
-- 
2.55.0


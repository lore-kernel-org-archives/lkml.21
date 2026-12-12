Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797045874;
	b=lVtT/Fu3N2H1TsAetSLUTjj1BgR5PIuGVSM3uX/fiJNMx0LQLdvc8AE4x4S/mG8sIxU4
	 tcq9yQs3bc/Sau+YLh68j3akCdBPwAHu6WNZQYKZheazTI0OBIomQwWwrfXjKkBVxtnUd
	 0NQKLL3/TSXI8+X8EBhd8AN3+1pfUzvar/SklRKAWod5EOHGi1qIiJ5q6TbP/B/nKNpDu
	 fJ0cNp1gc8owpJyAlFTjMTUoW/T8xY4DMlIfv0B82KyQMfuodo5G1/G9PaFuoDyqZNljZ
	 ghsnjODRmS/IWqmCbLBZinjGrHiNUbqBLVxPp6vhGstQqJCm1cQwerkDvcbvqXcIetg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797045874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RxrN8AU5yjcJpVLha3mv8N6rIjJBmYpfVbdLSCj0sYM=;
	b=pq3hXbAZ9wDbw0REnfqhH6llGUyc/QH1MkBWQn7NAUNlYcpMk1WmcKrKgs/5/CxHNZEH
	 5yLv0nTmgE2Oer5A90wVvU2dM433SMrnfYS8hZ92s/imx1mpFlPBtyJd1tr2p27+gOwnL
	 DyIlz3c580X4itGznQkrMRNQ8yShUTPMYiLKfEvE3V5FKEa2hnCqQw9JQRIXZH3shTPB/
	 /9u222Fo4Q7fwsDwh51NEF48TIaEHMRY6qZzndLBXuuPqcQYoDKfCpNi/WhUkirj6JL82
	 zwoKa3/aSUNkmJiT+v/brZ+C7DySp347Vq4GPcdrQn/jx1uGuyjIv0tMmdlJZWfD2vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=MDPJRVFy;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 091EE606A32E
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 03:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 091EE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=MDPJRVFy
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-923f3cc84f5so3280356d6.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:24:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797045873; x=1797650673; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RxrN8AU5yjcJpVLha3mv8N6rIjJBmYpfVbdLSCj0sYM=;
        b=MDPJRVFyuFUKmWY98MTnHrDb2feTIlGew9Tx8bBkfzYXcZS5MFv4/dMezsgdYTDqqy
         xN2leUYgzSp3pmO9fKEvDgXfmQOHI+BeumaRplFc7f2kAduApW/+uGB/vwia4E/k2yMK
         djy1LTvRZe8I6DSZxdPA9XqZNl3+R8Am4gpUUYTwBNvfwyQv3eLLDJdSYITW7Mx6HMPL
         7PUSA25G/Q3CwFHA/yopLvqrj+SvPwLmzoDXeXHS5XDHXoTQgRK3we3Vd0829uK3CMAo
         0FdxbDoZvPp4kPOJMPmPPHWhnt2NOC6N5T01lH3qPH+ous9HDrboL+o4dk0+3+z+e8ye
         uDeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797045873; x=1797650673;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RxrN8AU5yjcJpVLha3mv8N6rIjJBmYpfVbdLSCj0sYM=;
        b=F6SvTxNiA8joQ43glQjfIv80p+KcvsTFIYVIqJglgoxsKPEstIjnMIPl+Se0zKqdot
         raPJB+d3WjJZcThNpLCM4ZvhDINtD98Tb0udZnoXXe0TU8HXr2ZlHriswIx08LEinVAV
         bW1OPOtGCz7GmDNPL2YR3sCb6gaw2hGHg0UmXdfjmH1bjB14VWPPemh28gyN76C0rbT8
         SHg5s0PkeVvmJFXvohkdcf9vKSS+b0DnjyWlJq7xJbl2YwqzfeGgyloj8bne49jZg2Zg
         Tf2F2CXXm++bdaFeyyGf/1WT3Ec6/P7njfdVm3C40HYqFGW2Z848/T8rFZeOhrUbaJvX
         oeZw==
X-Forwarded-Encrypted: i=1; AL+hErGBo1A+SYGdvSxbs3262ePoGNPBBZG7yo+2DUYPF+ZjNZsepIENHIAtThQs2yf3CdjxOvkdMZu7iBY09E0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWgIzMLrmaVYEmvcKCjXOJ8Hl62IaaZabjrUaXIy/63p146F4/
	j4sRYcdUT0ngcd7n7gBLHh4+fQNzwTBAfLLbBsBWrJDCh5JSyIELK1JY7oJh+BLe6Yg=
X-Gm-Gg: AZFdTZccW5pKjA3pddGrvVB0sSedxlsZq5Dm+qE7VzpKtriQJhT98cOcAK2WqQA7SAR
	HBbGZbXf5L8Xl/X5SOGS8wBZlKenLAXidUlLsM1rxgmQlV6Lr6F5W0dVbN17t4z3vluA962EAx6
	VE495KNIRt+JDcSwZUuLp07D0ZCii26OwQphGyhyxJT/wgMnwsfUvJhy3KkiH5hrLivY3vPcVbl
	h9UM2z05miPhjHXnDIs7hjwpShNNstwAg0aRxghTsVG50HfQho8RT79QJZlt8Ev4OwOJ8Rhiih8
	z/LbcrzMmFuxElYVT71zCEPzUlmSbm7Oua1LVkxo56y53WZrPCpTNwxiytgurnTNiQIvxSsHmCS
	nRZYyoRc/YaoBNAC3Tiv59e67MIBeXXEctgYyXzF/ej5jo/389tz/HZCnWKDTHu3CoY/xZPmE6x
	gZNL39Ehvns+9CreJvAVuLbTHSqPJT8/zfTBAVd7NDkiKSKlQChSNQUy3ofpkiegJPwquiFiDnA
	qZpFFPTSzb6kZPZ3r1DCdzx7g5bxIT35xx1Da5LoqjUrz3wN3GgrdJaaVPULAHl8Hrx+ep4jbUS
	vlmgqBvDKjsN7LFbOOx1j7V19tkLCtyCdY6WEwTeaJRDsNU23BKvH09dk6xMS2k+RFx6lQhQnsY
	lbQ==
X-Received: by 2002:a05:6214:2301:b0:923:ef3e:b08e with SMTP id 6a1803df08f44-923ef3eb095mr44363356d6.44.1797045873022;
        Fri, 11 Dec 2026 19:24:33 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:dd5e:58b9:ee7a:d349])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3eaa31csm35878186d6.19.2026.12.11.19.24.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 19:24:32 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Hannes Reinecke <hare@suse.de>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvmet: require authentication before property get
Date: Fri, 11 Dec 2026 22:24:32 -0500
Message-ID: <20261212032432.8938-1-bugs@stellman-greene.com>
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

From: Andrew Stellman <astellman@stellman-greene.com>

nvmet_execute_prop_set() checks whether the admin queue has
authenticated, but nvmet_execute_prop_get() doesn't. In testing, a host
was able to read CAP on a controller that required authentication
without authenticating first. Add the same authentication check to
nvmet_execute_prop_get().

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: db1312dd9548 ("nvmet: implement basic In-Band Authentication")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline 03b7d7c0643b in arm64 QEMU with KASAN: an
unauthenticated CAP Get returned success before the fix and
Authentication Required after.

A reproducer is available on request.

 drivers/nvme/target/fabrics-cmd.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/nvme/target/fabrics-cmd.c b/drivers/nvme/target/fabrics-cmd.c
index 35d8c2abfcaf..8f381dc0fe59 100644
--- a/drivers/nvme/target/fabrics-cmd.c
+++ b/drivers/nvme/target/fabrics-cmd.c
@@ -47,6 +47,10 @@ static void nvmet_execute_prop_get(struct nvmet_req *req)
 
 	if (!nvmet_check_transfer_len(req, 0))
 		return;
+	if (!nvmet_check_auth_status(req)) {
+		nvmet_req_complete(req, NVME_SC_AUTH_REQUIRED | NVME_STATUS_DNR);
+		return;
+	}
 
 	if (req->cmd->prop_get.attrib & 1) {
 		switch (le32_to_cpu(req->cmd->prop_get.offset)) {
-- 
2.53.0


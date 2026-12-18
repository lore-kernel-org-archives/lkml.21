Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568421;
	b=yIIFFOwbad7fkRCa5jY+anI4n5GJu2VnN17VBEBqs9b2WVu2jX0AHN7ty2mYneVkGhL0
	 79WWG48U36qcQZchDJlfkFzm42vLRAR1PrHz4x14RZO3qQR0bPGXIHTJfJzjxXaraHrFl
	 Bs3rfLtq7bGxRo3YnZZc6d/IyZu6FFLZTuvZtZbA2WcSgukqMP29/miubZqGm4rJ3YamX
	 y0x9rGWLAsb6ndUzHE53z+YQ2yRYcixhlo82wXeiekNs10/7q9IKca+cbrMDGo7HbNcf2
	 9gtLpHYyQGf3gprzYhhFZU1VefDeHRFWlEmG9axLxJQzQsnL7Eqgrf9D6u4eSjWm9ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hkb/pynq8HowoMdtwNEY5tFPqV9zkO/knc20oDOXrSw=;
	b=ThIJcZwstiFrZPimtxJbiT2/c3H50iO9B3T6kt4XrAca81eEC/tbokHEAEuMzGhj9P14
	 aIGaJVF4slSWQo9jjBdrGtwdGd6KWXxcE20C9dZ/SnM4w6gMIpCjYKz8/FYBnNdV18fmd
	 DowAqKnXELVw266osHYFsUAKbZQDq30+Hkcgn3iQoUWRizqySSTjlk/u//ga59MEgqpSE
	 S6c0MibzEKEd5qhKiFFA6hQ5rGGKwpYkYhU7rDZKpIatBOs9TNnoC0dY7PKp/e+1sHw45
	 pU5uzFOHiO2z/239yob1i0hjAcHmeQVWW+y0MKQZ4CoE2eL8XOMnMiKFnaGQgD12JVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bRKB4E0q;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A3AC606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:33:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A3AC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bRKB4E0q
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so11736295e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:33:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797568420; x=1798173220; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hkb/pynq8HowoMdtwNEY5tFPqV9zkO/knc20oDOXrSw=;
        b=bRKB4E0qe/nGBrLMx61l5VXMailtAUJCiRin1RsA+Vn5yckBPdDowMdcpuAgN43nSF
         0WrDzXOjdwj057BrGOdZCsC7Yf7sURQHvueMVov9ea83+pCirmjD8vYR6CMUMOilW9lM
         bs38Ev37gUafse4LLOEpDbJ+FlR8FtoOyVgzIkt1j+UdKpWuGVbzL4dW9BX47/YIpsrm
         wTRBZLs4OgdE1hEel/kNrFkyldZ2CsNBdy0K0NCwSoDaIQ4TDZT7z9Ywa+kNR0FZK+eH
         v6ZmKAc+/me6HXXTvQH+uTx0WX51fXPCboQKiy1f3NceXXWqv2mLGaKqHbREMEbtdpH0
         7QjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568420; x=1798173220;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hkb/pynq8HowoMdtwNEY5tFPqV9zkO/knc20oDOXrSw=;
        b=2qHN68DKtn8BvlqgtrKxHQ6p7ZCIlnqr6L5O12KhTEHOqg5R1dPcCI32+iDUYVaeVW
         +P30xK9zeVUbYXJRR7itK4N6Mvz+p+DvYEe1inaySaiF+B0CWegChMqND4ji4VgJey8i
         DQNlmBlAKlQnVrk5OTV9+foyygSWa0iIJB7WghqAvIX/pnt+bnOY2JwejMa4AU4m92U2
         YOfszkVk8g469ArA3M7RmztQxRAe+j7bdndXsmp2F6rx/dkqG09udeTmIJIS7t2snDXx
         eJ86BgkQhIeS5EhrZOZSI2M8fR4FKtxXFaI+L981u2Fi4s18DJC6QIl0eNkxKsCD/W1s
         qYaQ==
X-Forwarded-Encrypted: i=1; AL+hErHlQNG0DpnsgrVct/RcZEQk1YoNF9qXtoK57rqYq0W3q/8liDTwiNgV/T4U8J3+DL30KktD/7EUR/Ib8IM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSHuAAPWtlwn20IV18oyU9gUyEwCvSgQbHCybYAxtV658p0BwV
	aMtEuj7poIdxASur+ug5MpVU7cFeZP2Rh4SppLkZtctQlgQIupG0zWW9nJ3mkjNF1e0=
X-Gm-Gg: AZFdTZewehYBIop75PvA5KCIcc1eRrIRVOFQ9PoV4ILak2SzolryafsN4EUSNT9gEO3
	NyWo1mOeWyEzS89Erc4moYT194Rx/MNQ19hg3kyl40xGK5MemeS2QFPvEwuI+hAzKdFJG4potlZ
	PMHtqw4aG8iYkLnFP2plhTSCac1j0Zi2lxjWxB/JSNUzqrV2QA4HX7fZm000NL3MVdgwwcJZg2r
	Byc+fyI8aA45XyTe8/SdvrU+zdIPrxLBSKoPtqYBC8fy836n3JCaGOGmx/u1edH4+RvHxNxXF9N
	xvDPosi0uxLtdaHUqgVu4ivF4OrYa4/8Awh0fHEtUBlqAzWagTj8cxjOOHTHTIcSMwL47LfqtI6
	qNmy/t1w2v6MnsfqsWVP08mAcJKI1JjHq7qr64l5KyT2blDK5iklXDUOkcQF4PpZyS/LtkU35cb
	lPTwdVm2OnsZp/9vwWF9YQGmrmSZrofFa1AvezZc0lPiTf31LVIDVe3Im2+3ywbQ5T6RSWWy5/6
	/8SL3rOwyElrOAUy9HateIg3QR9kL1x0gRX0U6K48NFlTzBUrJHwQe+FsB/bgyDi20l8KhqOQNC
	XcO/GYWD8g0yShCMTL9L7UFmlhJtiMdiKMML9WO9FPrMG/B2Y2jRwBgqpspOe1zB/uXwsyxHqiJ
	kMAhgQYWIFGpkXodVnGH5E2Mc1y/lpXI95ESlNPTsRxlpBvqkibfhYdhYd7WwP4H2LGHO9+K+8q
	uEfhJKtH2k5U2WKtKQwNa2XxKfKccMkG99KyeQEdK0OcbfXTEAYQOeRWJAUJxs6zmhw10criVyV
	8UfBO4Z25/6HrRgFIsFaaxG2c09jTc=
X-Received: by 2002:a05:600c:34d5:b0:4bd:803c:837 with SMTP id 5b1f17b1804b1-4bd9e0fde4emr67903575e9.17.1797568419475;
        Thu, 17 Dec 2026 20:33:39 -0800 (PST)
Received: from fedora.tail7e968b.ts.net (host-79-0-11-79.business.telecomitalia.it. [79.0.11.79])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm16920381f8f.30.2026.12.17.20.33.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:33:39 -0800 (PST)
From: Luis Di Vittorio <divittorioluis@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	linux-sound@vger.kernel.org,
	Bruce zhao <zhaolei@awinic.com>,
	Weidong Wang <wangweidong.a@awinic.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ASoC: aw88395: Fix firmware bin header array overflow
Date: Fri, 18 Dec 2026 05:33:38 +0100
Message-ID: <20261218043338.53554-1-divittorioluis@gmail.com>
X-Mailer: git-send-email 2.56.1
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

aw_get_multi_bin_header() reads the firmware-controlled bin_num from the
ACF blob and appends bin_num child headers to bin->header_info[].  The
multi-bin header itself also consumes one slot via
aw_get_single_bin_header(), so a multi-bin header needs 1 + bin_num free
slots out of BIN_NUM_MAX (100).  A top-level bin_num of 100 therefore
writes header_info[100] out of bounds, and a nested multi-bin header can
exhaust slots already used by an outer header.

Reject a multi-bin header when 1 + bin_num would exceed the remaining
slots, and check the slot count before processing each child header.

The out-of-bounds write was reproduced with a QEMU kernel harness using a
crafted ACF blob (trimmed log):

  UBSAN: array-index-out-of-bounds in aw88395_lib.c:182:19
  index 100 is out of range for type 'bin_header_info [100]'

Fixes: 4345865b003b ("ASoC: codecs: ACF bin parsing and check library file for aw88395")
Cc: stable@vger.kernel.org
Cc: Weidong Wang <wangweidong.a@awinic.com>
Cc: Bruce zhao <zhaolei@awinic.com>
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Luis Di Vittorio <divittorioluis@gmail.com>
---
Testing notes (not part of the commit message):
- Reproduced on a QEMU x86_64 7.3.9 kernel with an out-of-tree diagnostic
  module calling aw88395_dev_cfg_load() on crafted ACF blobs; no physical
  aw88395 hardware was available.
- Repro sources are in repro/ and raw QEMU logs are in logs/.
 sound/soc/codecs/aw88395/aw88395_lib.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/sound/soc/codecs/aw88395/aw88395_lib.c b/sound/soc/codecs/aw88395/aw88395_lib.c
index 7d0cbd3..cdaf0cd 100644
--- a/sound/soc/codecs/aw88395/aw88395_lib.c
+++ b/sound/soc/codecs/aw88395/aw88395_lib.c
@@ -163,6 +163,11 @@ static int aw_parse_one_of_multi_bins(struct aw_device *aw_dev, unsigned int bin
 	unsigned int bin_start_addr;
 	unsigned int valid_data_len;
 
+	if (bin->all_bin_parse_num >= BIN_NUM_MAX) {
+		dev_err(aw_dev->dev, "too many bin headers\n");
+		return -EINVAL;
+	}
+
 	if (bin->info.len < sizeof(struct bin_header_info)) {
 		dev_err(aw_dev->dev, "bin_header_info size[%d] overflow file size[%d]\n",
 				(int)sizeof(struct bin_header_info), bin->info.len);
@@ -193,6 +198,11 @@ static int aw_get_multi_bin_header(struct aw_device *aw_dev, struct aw_bin *bin)
 	int ret;
 
 	bin_num = le32_to_cpup((void *)(bin->p_addr + VALID_DATA_ADDR_OFFSET));
+	if (bin->all_bin_parse_num >= BIN_NUM_MAX ||
+	    bin_num >= BIN_NUM_MAX - bin->all_bin_parse_num) {
+		dev_err(aw_dev->dev, "invalid bin_num %u\n", bin_num);
+		return -EINVAL;
+	}
 	if (bin->multi_bin_parse_num == 1)
 		bin->header_info[bin->all_bin_parse_num].valid_data_addr =
 							VALID_DATA_ADDR_OFFSET;
-- 
2.56.1


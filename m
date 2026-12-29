Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.244.194.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544768;
	b=abD/sOYFPEhNjNy9Qkc+hlbiTXJggUit47WFRDvvkqS5TWCbU2qb02vh44+yZHQMXI9m
	 uEF3fdUp2r+gMZWaDTgHUovYDKT0uRCIv8uOSiWioG407DydSEp2M5tzbgW+zYm6emhxF
	 0R+Z9n/bFj9c9xFskafkb8BNM5B1vjtZGZOZYRsZoQVgPaWRKnlhVZ9f4TqbD0ZqKPs7Y
	 FGTYJAtE/G6zrOV5M2fno/i/6PM1VyABuZ96f8kGR8C81bbY4qK1OTueGRN4zfp4IW9DH
	 nZEATTTYkfHjyk2pboucy1BZH6HfTu/dpKkeA8O5VxaBMOaeSrsyLmHl0nnUXmWGM+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544768;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:Received:
	 Received-SPF:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Queue-Id:
	 X-Rspamd-Server:X-Rspamd-Action:X-NC-CID;
	bh=Td5TvDO9IxEprUvuclzdGfc5Ye1Vn8vZjkbnBJ7I+BE=;
	b=SWn3Y02g+vo+NowvMfNaw9Hyg5nWg0Y5j0kJ2xbv1c19GKo6uaWxKkJoz1eBjjz8yqtp
	 Lm77cn5fsTQF4CEUGBBWumaovyxUAF2FLzXsCt01BeNQbDYux+FAkX7soEW9RJJhKMG9F
	 UXqiGVUyMqIBh6WeqvzsaUDUn3o0EKURaaDXsHx6N01+tzT/T/dOxaOO5ehaKkR6bW4Mv
	 BMDP4VX66IwboPgJEpKZ9/ll1hBMaMATobJhevxFybgjGvVZN880LqT4cZwXXN/07B/mF
	 3YC5h9LF6mCPf07J1SBAzf3mK9ULueO9ukjNS/b/86CwzhbSgEvWQlMXaHaGWDRmwuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phwe.de;
	spf=pass smtp.mailfrom=phwe.de;
	dkim=pass header.d=phwe.de header.i=@phwe.de header.a=rsa-sha256 header.s=key2 header.b="AN/tXfLN";
	arc=none smtp.remote-ip=185.244.194.184
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [185.244.194.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B34606A31F;
	Tue, 29 Dec 2026 11:46:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41B34606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phwe.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phwe.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=phwe.de header.i=@phwe.de header.a=rsa-sha256 header.s=key2 header.b=AN/tXfLN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=phwe.de; s=key2;
	t=1798544759; bh=DohxgwniKfH6xxhYyHr+tKo0ED4t6PPW7LWpzaL/wjg=;
	h=From:To:Cc:Subject:Date:From;
	b=AN/tXfLNFyxyVwDi2+GEvE8ExL0ZzGC6/iOJdMAr3bwbXSl9lajw43d5HT3YzL0pT
	 3BV7Ir/oiOenrfWUt8UYwZm9TAw4Piu030/GpmGDy9tH85aNQRbtaAUfcoB3iv4adr
	 F+d8L2kQHiLHFAL+KvsdX8eVMbO8BplIrh8z6ciNCCLdUwH2c6UemjptCP0QkG8bni
	 hPDYa7R3Z92DD+Gnks+5knezYAj0LOeyJmz/hNQbh2DQFFUdZQEnDCZR+XgHLDEbVm
	 +KjbmDt/LGdp/rXgS4ZphmrWeSPcVh2m//6GvKvsuT/FnuFIxtBC5wWn/ku5clgcO6
	 N8AB163gEthGw==
Received: from relay01-mors.netcup.net (localhost [127.0.0.1])
	by relay01-mors.netcup.net (Postfix) with ESMTPS id 4jzBHC2L7gz9H37;
	Tue, 29 Dec 2026 12:45:59 +0100 (CET)
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by relay01-mors.netcup.net (Postfix) with ESMTPS id 4jzBHC1dLwz7y3B;
	Tue, 29 Dec 2026 12:45:59 +0100 (CET)
Received: from mxe95c.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jzBHB68yYz8scC;
	Tue, 29 Dec 2026 12:45:58 +0100 (CET)
Received: from mandalore (p5dd25616.dip0.t-ipconnect.de [93.210.86.22])
	by mxe95c.netcup.net (Postfix) with ESMTPSA id B733E80168;
	Tue, 29 Dec 2026 12:45:55 +0100 (CET)
Authentication-Results: mxe95c;
	spf=pass (sender IP is 93.210.86.22) smtp.mailfrom=kernel@phwe.de smtp.helo=mandalore
Received-SPF: pass (mxe95c: connection is authenticated)
From: Philipp Weber <kernel@phwe.de>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] soc: qcom: qmi: Don't read beyond the end of a message
Date: Tue, 29 Dec 2026 12:45:15 +0100
Message-ID: <20261229114547.322819-1-kernel@phwe.de>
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
X-PPP-Message-ID: <179854475599.2697609.3117179078398801980@mxe95c.netcup.net>
X-Rspamd-Queue-Id: B733E80168
X-Rspamd-Server: rspamd-worker-8401
X-Rspamd-Action: no action
X-NC-CID: uyerioq8d17kHzMsGQRJITtdWStJQDZCZRki0ae/xQ==

The QMI decoder doesn't check that the values are within the message. If
the message fills the receive buffer, it reads beyond the end of the
buffer. The buffer of the protection domain mapper is too small for one of
its messages, and any local process can send this message.

Patch 1 increases this buffer. Patch 2 adds the checks to the decoder. With
patch 2 alone, the mapper would reject long crash reports.

IPA also has a buffer that is too small. Christopher Griffin has sent a fix
for the net tree [1]:

  net: ipa: Make room for a full INDICATION_REGISTER request

Please don't apply patch 2 before this one is merged. Otherwise the modem
doesn't get an answer to a request with all optional fields. The buffers of
the other QMI users in the kernel are large enough.

There was already a patch for the decoder on the list [2]. It only changes
the decoder, not the buffers.

Tested in QEMU with KASAN and an unprivileged client. The old and the new
decoder give the same results for all valid messages of pdr, ipa, ath10k
and uaudio.

[1] https://lore.kernel.org/netdev/20261228-ipa-four-fixes-v1-3-644f89377e7d@gmail.com/
[2] https://lore.kernel.org/all/20261221173015.381607-1-bsnmyt594@gmail.com/

Philipp Weber (2):
  soc: qcom: pd-mapper: Make room for the crash report
  soc: qcom: qmi: Don't decode beyond the end of a message

 drivers/soc/qcom/pdr_internal.h   |  1 +
 drivers/soc/qcom/qcom_pd_mapper.c |  2 +-
 drivers/soc/qcom/qmi_encdec.c     | 29 +++++++++++++++++++++++++----
 3 files changed, 27 insertions(+), 5 deletions(-)


base-commit: fe13a9e3e62e03e2d6daa2754c77a6377b1b12da
-- 
2.53.0


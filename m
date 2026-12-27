Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.120.2.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798369254;
	b=vNNZ3ibJQwtsSDdXB+b7HlvNjHhU4OMe1YMajhHA5C44e/svyZSoMKx40v8z3hOYGcOZ
	 7gQrB8jN9S1FPFF2QwNlzZDGV94M0lig8AsiybbDJdJrwG6mlQvrpexUiW3g2sQW9WTug
	 9crTTnVqd6MZx7kgxEyzVmive/R72Y3Loi+kZq9B/jwwpKZU4aP7iVV8mMMnDMgRWwS/D
	 lLun90XFLii03e6rNIE5TT6BSiTj6ExY8E+ciEQf23FUZ4avmup8kKwkw9oEoVVVQiA9w
	 26pSz9TM4CHm57JyNYKSnpwH9vWw6TTcztpTpH32dpsZe8c0ICcKPcF+bRMi+WOePtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798369254;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Mx1S4ZMndn8VuQXouu75DCwMRrcVH+Kn0tQnop2ZmtU=;
	b=i7i7VFZn3N2OhVJbMsiL6ZMdzNUz2iDjr5sLA5YzdHDzfeI6E/jFs3KMG9VjFOc9PNJ0
	 escJJX+ELdXBrKJQwWhhxvzV0OFLjxUKlP7Qq+V0WrjjhNU+f9WXh6kmfoimsnHy94hJS
	 ma6pedbzShzvrZQHt+7LWtF4TeqxizCJV02EvL0Q2v2F+h1Ny2DKscJ9UZY134KV4BBXF
	 GKmdKGXYjVoybRaBZhQ2SrbFfj8AQcY97qQFmtuWj+2LXITqp1d8SQRJxBLfTd3+TYZxN
	 Bbqv6z7BJqAuS94NF23LI9oZgFTLyx35lpqyqYjQtQC/XC3AWevN5clxex0XQjkOobg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sjtu.edu.cn;
	spf=pass smtp.mailfrom=sjtu.edu.cn;
	dkim=pass header.d=sjtu.edu.cn header.i=@sjtu.edu.cn header.a=rsa-sha256 header.s=default header.b="BJR/mHoh";
	arc=none smtp.remote-ip=202.120.2.184
Received: from smtp184.sjtu.edu.cn (smtp184.sjtu.edu.cn [202.120.2.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94571606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 11:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94571606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sjtu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sjtu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sjtu.edu.cn header.i=@sjtu.edu.cn header.a=rsa-sha256 header.s=default header.b=BJR/mHoh
Received: from proxy189.sjtu.edu.cn (unknown [202.120.2.189])
	by smtp184.sjtu.edu.cn (Postfix) with ESMTPS id 5C6AD1421AF;
	Sun, 27 Dec 2026 11:00:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sjtu.edu.cn; s=default;
	t=1798369242;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Mx1S4ZMndn8VuQXouu75DCwMRrcVH+Kn0tQnop2ZmtU=;
	b=BJR/mHohCDiZ2vln3Oy9QjAFMldJuZZ5ae1U4qP6EE+3iV2YoJNRqmmvcl+pdYMHXuYcdg
	0aayox/69G/p3dzANkn1n6jpSs6cTo21MnDBT4w98vWQvikncjosvLqV35rS/J1vvqccwf
	fq8DrCzNgo/9sWdsmHfKlAqsk2LQyLR03lbzC1dsy1Y48y0gLOC1TzqfXasMI89m6Gp5aI
	Z/FkT4p+BD9j4pbvjxu5JggiXpcY25qxKkdAcxd/N3yJIKLU/qTzLVG4W622ueQtbKngAk
	5jd0lSafjHLcDXdS1eJ5ELoUqg27PE6F2kS0wXrki88iVGIZfnIjaPfIt709DA==
Received: from appleA3448 (unknown [202.120.38.199])
	by proxy189.sjtu.edu.cn (Postfix) with ESMTPSA id A4AC3260B59;
	Sun, 27 Dec 2026 19:00:41 +0800 (CST)
From: Yuhan Ren <meandssh@sjtu.edu.cn>
To: Tom Lendacky <thomas.lendacky@amd.com>,
	Dan Williams <djbw@kernel.org>,
	Alexey Kardashevskiy <aik@amd.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Lukas Wunner <lukas@wunner.de>
Cc: Yuhan Ren <kh05ifr4nd98@gmail.com>,
	linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4] attestation/tsm-report: Return zero for absent report blobs
Date: Sun, 27 Dec 2026 06:00:40 -0500
Message-ID: <20261227110040.80330-1-meandssh@sjtu.edu.cn>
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

From: Yuhan Ren <kh05ifr4nd98@gmail.com>

tsm_report_read() frees and clears outblob, auxblob, and manifestblob
before calling ops->report_new(), leaving their cached lengths intact.
If a provider succeeds without populating an optional blob,
__read_report() sees a NULL pointer with a nonzero stale length.

Return zero from __read_report() when out is NULL.

Fixes: 70e6f7e2b985 ("configfs-tsm: Introduce a shared ABI for attestation reports")
Suggested-by: Tom Lendacky <thomas.lendacky@amd.com>
Cc: stable@vger.kernel.org
Signed-off-by: Yuhan Ren <kh05ifr4nd98@gmail.com>
---
Changes in v4:
- Rebased onto commit c02d6cf469af ("attestation: Start the new
  subsystem using tsm_report and mr"), which moved
  drivers/virt/coco/guest/report.c to drivers/attestation/tsm-report.c.

Link: https://lore.kernel.org/all/20261209033120.45420-1-kh05ifr4nd98@gmail.com/

 drivers/attestation/tsm-report.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/attestation/tsm-report.c b/drivers/attestation/tsm-report.c
index ad400fb..83f6532 100644
--- a/drivers/attestation/tsm-report.c
+++ b/drivers/attestation/tsm-report.c
@@ -250,6 +250,9 @@ static ssize_t __read_report(struct tsm_report *report, void *buf, size_t count,
 		len = report->auxblob_len;
 	}
 
+	if (!out)
+		return 0;
+
 	/*
 	 * Recall that a NULL @buf is configfs requesting the size of
 	 * the buffer.
-- 
2.53.0

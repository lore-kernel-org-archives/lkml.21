Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890558;
	b=fGv8Q76y1b7TN64ZWCbL6ukXsLQUsPFrfRFlaqYnLYksGLoF56d32JDPOX+mbs77O1zx
	 Ro7hfTsztBIDF/n3ruLH/w5pMsuLljS12wcRAHMyWXzmi6yKel5rCZDNVVA/I10ehJGKB
	 d3x2TA0zYijqg2onWcvoSQqWBkH+eUivb+ihpr2h2ESRT7qK/iJeu0pfb0s1kEwCsowNb
	 D4EMaVGogpB9DScb7+XbwtUfE5cE9FM4InTQwU3JfOP4A+OrQ/4jgvhHuLr3PPCO9o3z7
	 cMWBIcnxRFgLJvoB8xdluQhBHy6kJQesR+yuOlldZx4g8XSzjYzC5JcMtOqoRiWvQoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rx9P9hTBOxCBy4Og+QVX43oPf5/n5TaDThVMg9rm33k=;
	b=hc3J8KK6Qd6VVMWBjOur5gOkN7/E8YtWY7R7r10iUY2ZWut5UTItRaDRdG1MCW4G0jKj
	 HQTCgNI5F5CTBxFACPsZkH/VDglHAiRf3T9Wfz8o1cydJeSX7nvdFOaaT3DIo37VL57DS
	 M2nFkXkmzfI2PKk4WAY7TjxmWtk/zLGerD4bHFAEj+w6/tnIwuto6NExJZ5J7j/I5q/u5
	 5zd7MRLZ/FpnlLLhfnEgOF6bf2Y/8AjEEDqM0z0ucfxPMVGVo5ZGkn5CtnxhVB4LyWo+3
	 FTLMYnEkFAmWHzY/y0ZsEJAC7bPwLhKx8IWGezWcSYCqf4t4K6X6I1Ww5hSe+z0P2ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y0IwcjrN;
	arc=none smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 878B0606A33F
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:02:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 878B0606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y0IwcjrN
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-514725ae55dso164875fac.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:02:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797890557; x=1798495357; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rx9P9hTBOxCBy4Og+QVX43oPf5/n5TaDThVMg9rm33k=;
        b=y0IwcjrN65oU1GtlTIqplYPtM0AO3CesAGuDE2BgnCFgNJNkZWoQct798P9cUMFALs
         Cy5mHWTwZP6u3LAMFHkUtzMS3V8v8T/ziZO/JXwbN6IDbGk63LauTaGL0G/IE/KPc57Y
         35FZH+aZNiiEsV9cn9rsKZVEXMl/ygvVln+/xBe8RTgAkN21hFgUchatBXIZgIENKxJR
         WwnoZwpPUZHdjpd57oMZggqnyna1i/ugYFIfYBbJbV0bSch9CljDK0dZVQyjdBhsIr7W
         KA1auS4rvr0SHzkd1JhpUacsoWtmWqyAfgXvNk2PK4EOyez5rqVsB31Lzn9q31buU+5j
         Dkzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797890557; x=1798495357;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rx9P9hTBOxCBy4Og+QVX43oPf5/n5TaDThVMg9rm33k=;
        b=LhRmPcTDtDPiDLdHVZoeiAjT1uQd7hP6VSjmZj4R5tXEbKwhsQhvtGBgJO9JhP19o0
         PGqlzJwUiOjofMeW1n/AXoanPt/mRwVKrpgt6RS0B49Sk/wlnHGhhZROCf9Ss9axsMBe
         TCH8hmHEbAaPtenrgSdx34QfcPaeTjuHFuyqeBkIx8X3rjqUUTCcTmPlg/v35R98F0Mm
         SeEHTG0uXEuw69xcafeG/rFpuo8BQdSgH9tWFBhM5TgJB+e9t5goIsHamucMB1PcX6yF
         tNZoxLorR7po19xGfV8/ncsPyF2DyhZDMgxYSl21MQIL9Ih4rPri8opdo3xsOd351+DQ
         Igvw==
X-Forwarded-Encrypted: i=1; AL+hErEand+Be6Jbi9QLnKoYgulcaQ/uXXLklDgy6+6t9fPCcAlLWFrt3F9uGqqt+zYNV2T+jQZleeWx85Thxwo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHE/oulQ2gzZNPNlcVzHgfA6+27jGle+ZsFKmz6dC3EAKu19vop
	Q1/LpK/qRt9LllXlZp2J56teM0U4yIM8u1kWi16W4YNBwJGBErJ8MO8I
X-Gm-Gg: AZFdTZf5FU4JkBECzSucPGXR+NqVSfcr8FTc2tzF8R0qlXtetcq+j6Qw4+9TD1R+nLI
	AC+OsHlRX3hTTU8ZDbDFI8Rg23x3NaZB7jnnK/TLYsFOO8veBivzxduAwCNA4c6vFbV/vKUzBou
	UCpcyUhL3zOGVBDA9AogDJjYzp+ahV+usk8Vsf2sYf697KsvebgQ7+a6Rfa8UNjnE3JPvi7Df7H
	+QDozj6ZMj4kQklO+ndNlT1inZT1tyhXu9MLzTd1b0O1uZULo4997ayQ3L/csjh1QAjS79qi8dc
	51sCkcYRpKO1HrQ2OHqR+qhM4z4O3RZvXTlv+MfcqwsM0IHymuBKwo0OZ6g4atFk7QJxxTjzxwX
	//ppA2Lf0gTD8RIu+MKa5V14BYJngTKbPvtjduWUNlldThqCcdLA+UaItExEGHL4Q3x2eaUIm1P
	p+IUW2w2OjvQJaly9dnehQx+oFFGlBb9KwfjcBElBauN902BS4up5bMm+zajddzNh+daTi8WPX9
	u7rB6RWn9SCsH0DCbRnadfsolD3noSizA+nZ9yNvjS5viTyqnNY7m4nE7kHZ1V82u59hY4i3kmZ
	y0J2AT4oDW2bLPu2qhHDTJ6oWWcP5TOL+D8ox+1LRZaxV1ZcwKibcKiZUQvAw1jHG3znM5A8S6w
	3zXL/4PQxGvj7e5xxKDkKdPwPSOa8ghKdoMBSBYhL0YmLbs0Wdj/XIK4R1gJz+ikpqPQ83dxzVg
	dpXAMG
X-Received: by 2002:a05:6870:a195:b0:494:2141:c0e4 with SMTP id 586e51a60fabf-51a788cd4e4mr29379fac.29.1797890557453;
        Mon, 21 Dec 2026 14:02:37 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120a18a2dcsm7486648fac.9.2026.12.21.14.02.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 14:02:37 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Zhu Yanjun <zyjzyj2000@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Bob Pearson <rpearsonhpe@gmail.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Vangelis Tasoulas <vangelis@tasoulas.net>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH rdma-next 3/3] RDMA/rxe: Set a completion status on the remaining check_ack() errors
Date: Mon, 21 Dec 2026 14:02:31 -0800
Message-Id: <20261221220231.48411-3-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261221220231.48411-1-evanfengff@gmail.com>
References: <20261220234734.16951-1-evanfengff@gmail.com>
 <20261221220231.48411-1-evanfengff@gmail.com>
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

check_ack() returns COMPST_ERROR in six places without setting
wqe->status: a read response or an atomic acknowledge whose AETH
syndrome is not an ACK, an atomic acknowledge for a work request that is
not an atomic, an unexpected read response opcode while a read is in
progress, a reserved AETH type and an unexpected opcode.

rxe_completer() warns about a work request that reaches COMPST_ERROR
with IB_WC_SUCCESS and completes it anyway, so a response packet that
takes one of these paths completes the work request with IB_WC_SUCCESS
and byte_len set to the full length while no data was placed in the
buffer.

Set IB_WC_FATAL_ERR, as the sibling path for a read response of a
non-read work request already does.

Fixes: 8700e3e7c485 ("Soft RoCE driver")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
 drivers/infiniband/sw/rxe/rxe_comp.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/infiniband/sw/rxe/rxe_comp.c b/drivers/infiniband/sw/rxe/rxe_comp.c
index 917963ea7c2b..84517990dca3 100644
--- a/drivers/infiniband/sw/rxe/rxe_comp.c
+++ b/drivers/infiniband/sw/rxe/rxe_comp.c
@@ -316,6 +316,7 @@ static inline enum comp_state check_ack(struct rxe_qp *qp,
 			     IB_OPCODE_RC_RDMA_READ_RESPONSE_ONLY))
 				break;
 
+			wqe->status = IB_WC_FATAL_ERR;
 			return COMPST_ERROR;
 		}
 		break;
@@ -330,8 +331,10 @@ static inline enum comp_state check_ack(struct rxe_qp *qp,
 	case IB_OPCODE_RC_RDMA_READ_RESPONSE_ONLY:
 		syn = aeth_syn(pkt);
 
-		if ((syn & AETH_TYPE_MASK) != AETH_ACK)
+		if ((syn & AETH_TYPE_MASK) != AETH_ACK) {
+			wqe->status = IB_WC_FATAL_ERR;
 			return COMPST_ERROR;
+		}
 
 		if (wqe->wr.opcode == IB_WR_ATOMIC_WRITE)
 			return COMPST_WRITE_SEND;
@@ -352,12 +355,16 @@ static inline enum comp_state check_ack(struct rxe_qp *qp,
 	case IB_OPCODE_RC_ATOMIC_ACKNOWLEDGE:
 		syn = aeth_syn(pkt);
 
-		if ((syn & AETH_TYPE_MASK) != AETH_ACK)
+		if ((syn & AETH_TYPE_MASK) != AETH_ACK) {
+			wqe->status = IB_WC_FATAL_ERR;
 			return COMPST_ERROR;
+		}
 
 		if (wqe->wr.opcode != IB_WR_ATOMIC_CMP_AND_SWP &&
-		    wqe->wr.opcode != IB_WR_ATOMIC_FETCH_AND_ADD)
+		    wqe->wr.opcode != IB_WR_ATOMIC_FETCH_AND_ADD) {
+			wqe->status = IB_WC_FATAL_ERR;
 			return COMPST_ERROR;
+		}
 		reset_retry_counters(qp);
 		return COMPST_ATOMIC;
 
@@ -408,6 +415,7 @@ static inline enum comp_state check_ack(struct rxe_qp *qp,
 			}
 
 		default:
+			wqe->status = IB_WC_FATAL_ERR;
 			return COMPST_ERROR;
 		}
 		break;
@@ -416,6 +424,7 @@ static inline enum comp_state check_ack(struct rxe_qp *qp,
 		rxe_dbg_qp(qp, "unexpected opcode\n");
 	}
 
+	wqe->status = IB_WC_FATAL_ERR;
 	return COMPST_ERROR;
 }
 
-- 
2.39.3 (Apple Git-146)


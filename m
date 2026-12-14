Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219051;
	b=paUfp5rixWfaH7S/0RzYqH2FfkpvCR2JlfnkIK0WuYmTgklZwXV1yxM0UCktFiTAvLfd
	 XxI/t5JZat8dlOVoRK1AGrsaEfLB6GX4jQQVU4HeLcZ6J+7J4gwNpc0ZYPsC4+Iu+/IzG
	 +DR+1rvOl6Buxx+tXH49En1pTao5Gu4ZZNjUqZ1xX48BwOBLOD5MkYqZIlzxdTE6btjgl
	 ftTeTUbP3bA/Jm65NxZEeptQ1WgzGraOrxoBVD/K8gZI4TPiwf/kJzeL1NHeG+u/3qf1N
	 g5ioOMPiANnJdzK4q/FcVseeDvP/ex8m0B3RB4vcooakmoDi8tol9rX0Su1C6LnK+oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=uHobEzydMs0NRDXyqETyNslLG6NuolTb/R64t5DmVc0=;
	b=aTD1pJYyZMWaupx+h+g3r3a1EeeQn1ho/L/OecQv6Fw0KlmcrNvEf3MXoezbiQ0yJ01d
	 JIdY8jEhcAa0w/QTv9QEAu3K/+bw3lEePmSBGmrtwXs/A1zWe1ekXzs6zduAAylEZd2z5
	 De6lgN6J0IAY5YUGr0EimvEUF67xt3+qhwZ4ai09yLOXlOOMCFE3EoFzY2Eyx+Hm0VAuR
	 7Ir87PXZxAjjP3CqmU60/E7CAEBaTi4Ph1jeeHFwyv1AuMdHSQIZipb3b3nKfAedDnQ34
	 ZBNqO9sOsHwXWu2c+AQ+yueU8z5LGJto5a11AHq/TT+Ia7ibR+AKPXNc9mRGwwWy9Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFTedW6a;
	arc=none smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33519606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33519606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFTedW6a
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-4877837890fso1431589fac.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:30:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797219050; x=1797823850; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uHobEzydMs0NRDXyqETyNslLG6NuolTb/R64t5DmVc0=;
        b=vFTedW6a5G+ddELgp/LTnj5XFskK8GbhDzcsCAagv44kTlekmwA8IN3awFSEAmh7Sq
         OnXZq+cuvZ70EVj289ODkF3ssPTD1aa4649jjrrQKKmtKH/3QhX2BK1oaTtAYAm/+V7v
         6PyS6kHVK1Bcj/W61EFLo1yb2kZ5R1/MgqwlJgPCaBhyuR9A2UwkQwZ4nIh2Nlf7YQ8p
         t5eKYnu+YUHiEavZ+kRPBdAVdYSPFPhjZzZ06HIvm2s+/0ACCSXVxdaC/OgVoxwVvoiw
         v7OeN1Xe2wWkteQPe0kw/VztkvtQbPm4Fui6X7zV08PibDTaOKOZbs6Gc/knqRqO2Svp
         4BdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797219050; x=1797823850;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uHobEzydMs0NRDXyqETyNslLG6NuolTb/R64t5DmVc0=;
        b=Ud13UlFzAsT8iz8+9la1NTUC8rjkN+WrT1Fi+FxCColGvLHX86fi2Sd0nnRBan/cH9
         bcmBAICr1ZwtcBoDmijpDTCFICBfAzeNgFSGyEo/STeT0RP2AKRddT+qILnT0lPdr3fz
         vpXV8xREdDq9p4CTAEVyJKa14/FoCvTpoRY/leZfbRNGQoXuH5iR+EFNz64lmOBg0jeM
         05K1QEoQs/mtO2vxlm1/GtRRBb88Xim5WbA84Wy2SURTofQY4Z6CVs3IZ9bPYn3CI0C4
         qdpL6LLJZqwlb0lrcqaU6GQ9JZg/3fHXvzRSlBwgU4hGApAhdkUgnHwGC87NV40izX1Z
         81qA==
X-Gm-Message-State: AB4q+uFLtwuRszxapaNGOYlGoDjzNjTdiPgIZ/eyL80D++Z/Qt27aDgp
	BGHEMW1kKDud9zjZhOn9+P6v1ss9rTQ23KXBp6p5HLHvj1toRnDLCc/w
X-Gm-Gg: AZFdTZefFDBaNeGTrvxerRE3tCbfJUcxFtOizb7eRf8GxCtL/hI0QsRSJ0VEEVwcE13
	pIkIwMegeGI/mNWfoDcVZBCATFJXykqGi/pKZaGCyEeyc4uxqoMrZPIjKmXNEt/kqjOB7SRXuGT
	k2AmU6fzymuI7F1wRZgD+7hEyV33BHz+5rV09G6WwnG3yi1gt2t3xecinfuUsFzd2hQzlxkmWVR
	usQNT+lb4G4oXbqwLax8MHi8OawhpkbW7kFIrC+aIWq24i572EDgYy9i9fFtRf/2Olkr6rYN/fk
	AJZV7n0oc00VTlurPTIljk7Eo0F1ICqSYO3C4m2d+aRhIfcBWQ2Nvm5z+iYSRC2W0D0tJJV2RkG
	2EComPYMf74VRBEigck1gfgYGNKzAciT79SMhd5CLLWLhrBzsCz1YoD+VfoK//wp0tPwqdFa4ff
	MRJR1HmeS+fOaQVvJ3RzGQnXghvXE1I1vBY1Eixd57ZtyEhMnSSosI2wzSWKaHj6zwvWEQBJjac
	35lx7y/TtVQtunYrTOhUxnM4mAdBfK6L/OgemSxyN6I64B+xTUEc3lKKMVe2+znSoaWrfPe87sB
	XtbYAgw4k7J8Pvxd/SpVMavUddOeQ0R7YENkNo+eS70Jbzwt7dewHszZR8uCeccm+ZG5/N5qHpu
	AV+5zDz2Wuy5EOiORDBV+HgFFLdu8oneD/YmuAMlxGWMLEu7GCpaZlghYUIc8e2zryBWPFAZ3NQ
	nNXbJLsC8qgOTUaXRQzzSjgNIGP3nmACT5TSyHMW0yL21advHiHzZfJCeh9SbuwhuEIw8KvkGxc
	l0o
X-Received: by 2002:a05:6870:d207:b0:4ae:6f8d:6260 with SMTP id 586e51a60fabf-4fe2af10529mr5826431fac.21.1797219050058;
        Sun, 13 Dec 2026 19:30:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acc8ac9sm4257419fac.7.2026.12.13.19.30.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:30:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v5 0/2] serial: 8250: match peripheral-controlled TX DMA to
 the UART block
Date: Sun, 13 Dec 2026 20:30:43 -0700
Message-Id: <20261213-submit-serial-8250-dma-tx-length-v1-v5-0-954aa7c4fabf@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XRS26DMBAG4Ksg1jV+AA7OqveosjBmMG7BpLZBR
 FHuXjtIbZRVKmAxzPjzSP819+AM+PyYXXMHq/FmtrGo37JcDdJqQKaLdc4I45QwhvzSTiagdEy
 OqGE1Qd0kUdjQCFaHAa0UtT1nB3ZoKBMyj9LZQW+2+y0fp72OzCeokOg00UoPqHXSqiH9CuGC4
 4csbCG1B+PD7C73LVeamP8tFN/4NAqUaoQkQrzrSZqxUPOUp4VW9miWr5ksmqqkhENfdazrn83
 yz2Skes0so3mQPDaFYG3Hn83qwaTkNbNCBIGoa8lFSTlXj+ZtT8PB9xKjD3tEexrBARyzIYSzP
 2KsTSi+wFkYi9lpfF5a7NWER2OXDe+NNIO1A/01pPCKWGa/IZ5utx94OE8pbAIAAA==
X-Change-ID: 20261022-submit-serial-8250-dma-tx-length-v1-bf627278129a
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Ferry Toth <ftoth@exalondelft.nl>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 stable@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The Renesas RZ/N1 UART supplies the end-of-block handshake for TX DMA.
Program it with the length of the transfer about to start, and split a
wrapped FIFO into transfers that each fit a single DMA block.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v5:
- Point patch 2’s Fixes tag at the change that first submitted both FIFO
  segments in one TX DMA descriptor.
- Link to v4: https://patch.msgid.link/20261210-submit-serial-8250-dma-tx-length-v1-v4-0-e955a693166c@gmail.com

Changes in v4:
- Keep the reviewed length-ordering fix as patch 1.
- Limit peripheral-controlled TX to one contiguous block per handshake.
- Link to v3: https://patch.msgid.link/20261204-submit-serial-8250-dma-tx-length-v1-v3-1-7a6250992bd6@gmail.com

Changes in v3:
- Rebase on current tty-next for resubmission.
- Add Miquel's Reviewed-by.
- Link to v2: https://patch.msgid.link/20261023-submit-serial-8250-dma-tx-length-v1-v2-1-c3106ef4d2df@gmail.com

Changes in v2:
- Correct the Fixes tag to the kfifo conversion, as pointed out by
  Miquel Raynal.
- Add Cc: stable@vger.kernel.org.
- Link to v1: https://patch.msgid.link/20261022-submit-serial-8250-dma-tx-length-v1-v1-1-18cecc89a099@gmail.com

---
James Hilliard (2):
      serial: 8250: calculate TX length before preparing DMA flow control
      serial: 8250: limit peripheral-controlled TX DMA to one block

 drivers/tty/serial/8250/8250_dma.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)
---
base-commit: 9fad79584d4dfea535eb3c43a83d2ed639a6537f
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261022-submit-serial-8250-dma-tx-length-v1-bf627278129a

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273019;
	b=3y4VO1nE/qtx+5NTqhf3QIa+9YLpZG4Q3GQgvUEgfW33/RHNM/3sDOPxZueiMMNfHOiq
	 ipf/7xnEW2fGjd0W6XpBuVhhEzzzflE3qY9Lz61EZAHy50T5UhhsX0qxy6cuuw8Udypsq
	 pCcCiZrBDisfgb8xh5usYoETTgVnRF2n0nh/60cNBF2k3wOLJ2XiOuiGzgH7ECklTfNXO
	 7zLoOFjdvVutK/uZDUl2rJ6dQ5mCNZ6uFI5UYeEXWn1Cd1toAaQLdtVo3iQ7FmS0NQPYJ
	 LUktBV4XdiBlvInj48geyYi0Ij93S39dsFp6VB83FGObA8OOfX3sCN094++giBcpR3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=0IhzTdnCx6vpJ9cf1CEZGLGTw8MZ77Od0FeFkCJFe4E=;
	b=Se3/a+N/W06LhCtc4hG03grhjECK67S6V95goH9QDVceDFasgR9mypjARvmLNTbu8I61
	 yRJ615m20wU484bvPEOQfzbg51AtiEk7754FRib/GskdPb4HXwZG0hjVTZPr+4lKA01hB
	 gyCtBK0BiM4iAz3g8nF4+B2iKGsNYbcc3jLhvWJHyvnIwf68rckLqqZommN6TTohX0BxW
	 9WvgDC49JGiG5ZT1uiNj95MEN62R2ZhHkbmLqeEtARCT5mwPlbQFVQAXlXO6rP8DqpB42
	 oVC/g9J+O04D0XEoYMb3zAx1uNJ7F0/6e3Xmls2j8Ew0yrnzz77XyyHOJed3M0bid/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PT88dnF9;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 546E1606A33E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 546E1606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PT88dnF9
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-57fbeb95fe9so4493108b6e.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:30:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273018; x=1797877818; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0IhzTdnCx6vpJ9cf1CEZGLGTw8MZ77Od0FeFkCJFe4E=;
        b=PT88dnF9Bm/DkRPrdR8a+rSqgv6JBuX0gXNIXjYsGH6DZ/OkGCb0rcg+3Ew8VXEUO5
         EsqweNCPqJr4P6zR0xtUKkKdsFxU4cHT0rlQdwqKn0m7Eh2Sy6soUqcVvx3KSTx8SlrF
         IJMXgfGyQdXJorhW2e7dhdecFKPv2ESxDH7lv1YB1yUAkZQkXJKiXx2nzY7dts8lpq+M
         Xsi1QVPvxSViWv8QBvzXdwisoPEqSuGvLFlBcRMolnCQpnePT5JkyXGQf1Y4gol99jpp
         yuGycYdEUp6HmXd0JwjphOrjaJoEDCA1pjPv7tO0kcvoCNNmXLcuzeXKRBqoK/r3bs5y
         2Pfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273018; x=1797877818;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0IhzTdnCx6vpJ9cf1CEZGLGTw8MZ77Od0FeFkCJFe4E=;
        b=YJA1WyHc0Ss02p0uI9yziMTmaTKnYHir0TCN7vf1TgUZjB7+H+ZKJkot2OS2CoZ7RX
         efl7g3F9shLbt6tQXF6L8g+86dYofUv3OpNmtsyvRw/80ZM0ApqLrFpmc/YawHE4Zf0D
         r9JZKf7/NN6mFVWydLbXRTDqxfuzMafeO6Ifbp9r0vTPU/r+TKJdmwrrhGA1rg5XuBub
         e/QJBsfdWkGH33bIBTf2KN23trYf96FbnTna+6cdZP21q3ZLbUwdcihiP+EBvRNJLZTY
         tXASXVue/Bscp4L9H5mdmXWDAKiSkHQNgpDvk5Z+Rayan0RjxvX9qMR9SyJxggIXtUhE
         Em1w==
X-Gm-Message-State: APuU4Z+cn4vp1JfDuvdQt64sjARVUgwJO+VE2mUKCEvOUQmTL31yp/HO
	ujWsCNiLU2ycmsqvj/3z2fAKVAje/sPMHtL/TzBOJwed0Cr76rSje7tAQ4IdHS7RsuO7iH9BbBT
	8jKGwirvj0Nc1OHeTjQAgxQ2VhftJVPHg1dyHG1++W4X+OyfOTlUvyx+jY4+3LfWq9Dcmn2Z/Fs
	u+v25aR5e714b5nkAavGRdwXBFSs+Crc+u2FFRwAw26X0OfxlOC3ZmhCM=
X-Received: from iobgl19.prod.google.com ([2002:a05:6602:4f13:b0:9ea:45a0:994])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:859c:10b0:71d:88e8:ca27 with SMTP id 006d021491bc7-71d88e8d393mr48162eaf.81.1797273017959;
 Mon, 14 Dec 2026 10:30:17 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:20 +0000
In-Reply-To: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182938.3188494-2-dmatlack@google.com>
Subject: [PATCH v2 01/18] liveupdate: Export symbols needed by modules
From: David Matlack <dmatlack@google.com>
To: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, 
	liveupdate@lists.linux.dev
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jordan Richards <jordanrichards@google.com>, 
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, Mike Rapoport <rppt@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Vipin Sharma <vipinsh@google.com>

Export liveupdate_register_file_handler() and
liveupdate_unregister_file_handler() so that drivers built as modules
can register Live Update file handlers.

Signed-off-by: Vipin Sharma <vipinsh@google.com>
Signed-off-by: David Matlack <dmatlack@google.com>
Reviewed-by: Samiullah Khawaja <skhawaja@google.com>
Reviewed-by: Pranjal Shrivastava <praan@google.com>
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
---
This patch is also included in the VFIO [1] and IOMMU [2] Live Update
series, where vfio-pci and iommufd need these exports to register
their file handlers when built as modules. It can be dropped from
whichever series is merged second.

[1] https://lore.kernel.org/kvm/20261102153656.1431701-1-vipinsh@google.com/
[2] https://lore.kernel.org/linux-iommu/20261123044949.3610702-1-skhawaja@google.com/

 kernel/liveupdate/luo_file.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/liveupdate/luo_file.c b/kernel/liveupdate/luo_file.c
index 9bda37b0dc4f..de6c7fe6f4fa 100644
--- a/kernel/liveupdate/luo_file.c
+++ b/kernel/liveupdate/luo_file.c
@@ -936,6 +936,7 @@ int liveupdate_register_file_handler(struct liveupdate_file_handler *fh)
 	up_write(&luo_register_rwlock);
 	return err;
 }
+EXPORT_SYMBOL_GPL(liveupdate_register_file_handler);
 
 /**
  * liveupdate_unregister_file_handler - Unregister a liveupdate file handler
@@ -953,6 +954,7 @@ void liveupdate_unregister_file_handler(struct liveupdate_file_handler *fh)
 	luo_flb_unregister_all(fh);
 	list_del(&ACCESS_PRIVATE(fh, list));
 }
+EXPORT_SYMBOL_GPL(liveupdate_unregister_file_handler);
 
 /**
  * liveupdate_get_token_outgoing - Get the token for a preserved file.
-- 
2.56.1.987.g2ec0ab4260-goog


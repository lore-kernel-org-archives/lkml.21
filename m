Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520649;
	b=WVzEzU5dCDV7ahf8DfuAA7PgmGqNv4wvwAlMoIvAvd+tA/CyEZ/1bGdNyVdF+XKJbN2O
	 G/EVngXQbtbIEP6dRvaliY4qPVcC0ocCN3emBJ0AgNkJbxtoliQUovVs2S8a3vDFb0z5e
	 ngkd0Z1945cBhxuLaC4rIPQLoTyjzT96qe36SflOO8mMnzijrQEv2B3a9lQBLk7G3AFLf
	 sPdU49/e++irif1UVYxMVkAY8KSTN0IOfaEapDUff+fdFxgZcJs/92QMrgBANcIkNkJiR
	 dEm4MeukPknMJSCTn57r61JS83QeiNGCUaOP+isnhYhFmcV77MQqzkBjx7i4OVhZ1tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vCIV7rMBkx3I06lgBBuIhiTTnw/eO36ZQiJjUTaNKB8=;
	b=wwIvO3uO1EEUQUV0bniE5LVzJQewix3O01+otZAgatQgs0cApkCrg7Nfeemr8NiGaypQ
	 MVapCYvUD6xlf02+GinILGE4cWLmfHdnbAmhBKel5J7wR7nbhoanAUcAwjz8NO0hqy1UI
	 HaKDifdbaYXFpfra71Yfu1liIBlTxe2lhTKGOq6OW5YP6VLYaGwfqxny+Uzw9ziIJi6sG
	 MT9AT3GMgrbiHyOBC/+Qkahj1Ze1bJo8JsVFZX3q+HZyZxNXii3sRLxEN2nDDQpXIbsUm
	 2h44WwF3gSYpdaRGQINRIdWQlO9G6B+EvblTUJXQtpci2jPufoMfUEjjf25/ik7i0DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QSSZbxaW;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76445606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76445606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QSSZbxaW
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so1014171c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:17:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797520647; x=1798125447; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vCIV7rMBkx3I06lgBBuIhiTTnw/eO36ZQiJjUTaNKB8=;
        b=QSSZbxaWLfg4gKPL65bUXhIh48eqwZ/Ea7xSQL7DhLBCgjks6TCgpDV4TXBOabaX/k
         WM+4BAXkravQ5KW5P9sRsgugY6MJCDYlrL84FjS7xb2as2YTgk7YLHQQNqbpTzWhPues
         4rLJahAgC0YmJvoz8mJ9Q541+SCqMiVWrYvfxUskg4+SKdFMHUZ74CVvAJVTTqVIz2Jl
         bD3wTntY0AE+Trmofg7pvVhLKhQwDDOlO1ZxK792fZStY8HzsD/3gYswPrJw1s868ilr
         pIhJ9YXX23Cz/b1m4klwcC7F6kq06NasysOQFhQ7QB30dxs/21/s/wYvUu5L7Qx538Y3
         Tbtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797520647; x=1798125447;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vCIV7rMBkx3I06lgBBuIhiTTnw/eO36ZQiJjUTaNKB8=;
        b=16Q7/uAcsuYgWEEo/4jETXRdW+cnpYPbrdOgfZ6Vp1p2jmjurIxDf1SvKf+0ogPhwA
         33Z4IRbENJxmdIZM7WtQfrDpL3YOYfAzvXXbzvO2E6/XYeedJoWQOUIBBo8chFeHnHlI
         i9/wuoDljf/OsWXajLfe0uO2U4LsKguGO60F1tp+6ycz9T6204/88Stgg1dDf+N8KziH
         ywscIzF09IZPbDyPT838vlH7IVzB034hLk3ldK0nfxeaK60DzuC91xpCqY01ZqD39RXO
         vMB3MPoaalGNyZCHGrtPa1XczXoZ62Zh88IRVbtRNn6OEhqHk9oVd+V7miI5kOvRJKwv
         tbjQ==
X-Gm-Message-State: AB4q+uHq+RTxfzpxJNrAfeKF2onRGtUl0AYsjTX/x9F3jmfASc+NecGg
	4pQIESCMVCCqOWDS35LiVQ2SYGrxLp4sPSiYHDOPT0nR53gzVuZ5HfCc
X-Gm-Gg: AZFdTZeY69/zmOU7oL2deK6BLtBdj4r1ck6xfVnYjwVYxnZwxmoYyxGYvrIWHhcAcNR
	yMpnOCLT/BppZ7GssqHm32FJPHY5jGc/Hfi04MiIJtxZoJLrKN8On2fkb8+G3YPlglMBlVSHeBf
	ej+3+5TWzHVA1s46MnnOhX2G1f4Fdtof6mo3V3XtDjdMRGKiAtQs30UOwu6s4pnWPYep+dmOZUr
	7R09Ge/xBjfYG4a9nFSfjFrMwg8IC3gZPkxR+pLsgmid81w7VXaBw/raG5VzGZJdpLsYPwJhYOM
	y/8TxOKuQ52528PrkkRF18t53MQQkvte7vHr8VceV+QE+QNUQJnDVgW0RtAjEagbYPyWE1l+WH+
	p8MH4/oJaGmqJLHnQx3hrP5uLpWHzdor+/5ye9jeHFXc64KRNMd0oErSCyB1rRLgpkLhXUOAWs+
	O/0R5ZZALaBKGVWZW5B5QmcmQBel4CFpDLZD1Mn6z3Ts8SMw642Bc3aMEiXz+2qFWZi49P/zZbq
	H7rDQDRGCAaAeBKfAi2ZCWtc6iHjPVGc2ZtTh+Eubs4qZgMH/S3VrzaxtLryusI1EKQf2ZLsVys
	/9yLTq8HArKo9Ixj4gYVOgHpu3EWWFETJZG9DzqnRP2AwYJ6QJv1UXMwrpRSpZrFN0rQamBMPdO
	bMBqa
X-Received: by 2002:a05:701a:cc9b:10b0:16c:3408:760b with SMTP id a92af1059eb24-1bc09e4a227mr1890377c88.32.1797520646881;
        Thu, 17 Dec 2026 07:17:26 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm18519689c88.1.2026.12.17.07.17.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:17:26 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Dave Penkler <dpenkler@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] gpib: ni_usb: unlock transfer mutexes before freeing ni_priv
Date: Thu, 17 Dec 2026 23:17:19 +0800
Message-Id: <20261217151719.3943446-1-xyangxi5@gmail.com>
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

ni_usb_detach() acquires ni_priv->bulk_transfer_lock,
ni_priv->control_transfer_lock, and ni_priv->interrupt_transfer_lock and
then frees ni_priv via ni_usb_free_private() without unlocking them or
clearing board->private_data, triggering lockdep when the board is taken
offline:

  WARNING: held lock freed!
  ni_emu/87 is freeing memory ffff9d7b41dd4400-ffff9d7b41dd47ff, with a lock still held there!
  (&ni_priv->bulk_transfer_lock){+.+.}-{4:4}, at: ni_usb_detach+0x5b/0xc0 [ni_usb_gpib]
  locks held by ni_emu/87: 5, on CPU#0:
   #0: (&board->big_gpib_mutex){+.+.}-{4:4}, at: ibioctl+0x76/0x1bf0 [gpib_common]
   #1: (ni_usb_hotplug_lock){+.+.}-{4:4}, at: ni_usb_detach+0x17/0xc0 [ni_usb_gpib]
   #2: (&ni_priv->bulk_transfer_lock){+.+.}-{4:4}, at: ni_usb_detach+0x5b/0xc0 [ni_usb_gpib]
   #3: (&ni_priv->control_transfer_lock){+.+.}-{4:4}, at: ni_usb_detach+0x69/0xc0 [ni_usb_gpib]
   #4: (&ni_priv->interrupt_transfer_lock){+.+.}-{4:4}, at: ni_usb_detach+0x77/0xc0 [ni_usb_gpib]
  Call Trace:
   debug_check_no_locks_freed+0x134/0x170
   kfree+0xbc/0x450
   ni_usb_detach+0xaa/0xc0 [ni_usb_gpib]
   iboffline+0x52/0xa0 [gpib_common]
   ibioctl+0x42e/0x1bf0 [gpib_common]

Clear board->private_data and unlock the three transfer mutexes in reverse
order before calling ni_usb_free_private(ni_priv).

Fixes: 4e127de14fa7 ("staging: gpib: Add National Instruments USB GPIB driver")
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/gpib/ni_usb/ni_usb_gpib.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpib/ni_usb/ni_usb_gpib.c b/drivers/gpib/ni_usb/ni_usb_gpib.c
index 28de1d543ad6d9..105476283f5ed0 100644
--- a/drivers/gpib/ni_usb/ni_usb_gpib.c
+++ b/drivers/gpib/ni_usb/ni_usb_gpib.c
@@ -2377,6 +2377,10 @@ static void ni_usb_detach(struct gpib_board *board)
 		mutex_lock(&ni_priv->control_transfer_lock);
 		mutex_lock(&ni_priv->interrupt_transfer_lock);
 		ni_usb_cleanup_urbs(ni_priv);
+		board->private_data = NULL;
+		mutex_unlock(&ni_priv->interrupt_transfer_lock);
+		mutex_unlock(&ni_priv->control_transfer_lock);
+		mutex_unlock(&ni_priv->bulk_transfer_lock);
 		ni_usb_free_private(ni_priv);
 	}
 	mutex_unlock(&ni_usb_hotplug_lock);
-- 
2.34.1



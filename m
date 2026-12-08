Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772675;
	b=Q1r+rc3gxL7FMg0jR6yxiQDHhefKghOHIVbDqjIvkCJe+mKr559iwNNLsBh9cEc7JnWI
	 OEV4P7tCA/COBJcT0fgwAZSFkht0NNiCm9WcUeGW0ILR02AhNc2IRf4+jy9ujeETYfwFg
	 yYpv0A+ux/NutKWFOCYSecet4PzB5kO1uMd0337tbLM08OqWYlpZ2FkfW7Dqxu89+AZTk
	 G4j6NxwBwTlOj73KyMNGwQnwCTeGKlElCnGPhsbGt5m57qOItJHcLBSO+VPwi4NOqfydZ
	 P3jSbwGDeOybH2VkfGoeQANOEV0Ftw6siBuMhr4TQPWJJ6t5LrSupW/9TtBi/xcIjDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6UqoEe6imcwrf8YhKuuFwk4+iZqjJRBAbO/RPqbiKFo=;
	b=DK2UY7sWqwzjsZn6nMR1wqam66J7Iysw8r0C2A1B7lSRiBWADLYH/ldeNZszu5ozMzd2
	 QzEMmJSg511vGH6IftMHXPt6K+SuaGXkVicZLIiV0XsiLY7gC3DfVGf60mk1Y6Gf0So4a
	 rXITp69MTRciLwEcitTj7TwRGh6AY6d1ml94aAdSEt1bWvMSe7iang+i+aji39X20CI3E
	 FvJQ8KqYlAjNYJpGrmSdtPS+YdFjsQZ7widne5Q0JImOfNsn2bhe17qoyTAh/DqhJlBEs
	 ruihWlaAcpW/A8xivW2di4vcola5TgHVMmf0xqNmcV3lVjp+nsdNHIXR960pvAwHFQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHx1QUGc;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4257606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 23:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4257606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHx1QUGc
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so310947c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 15:31:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796772674; x=1797377474; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6UqoEe6imcwrf8YhKuuFwk4+iZqjJRBAbO/RPqbiKFo=;
        b=zHx1QUGcqrhjE9U9p5eDrmqfIIZwcmJvG6uu0mPjM+8cMC1KRWP8ZR8K8LVqaRxR+q
         /U5yBgpARe6r5wlqZmKNcrVtqWx+b4FVm3jNZ2bm0quqlZKtdBw27tJCJjF990LXw3b4
         YoZyK844w5/iiDse7D+BUq31ekpVviZj3wd7sXlZCVF9iSbRNQyNvE7zWDu7iJ4mKsNF
         26Gnr81qmObt9Ye2/gboYwk/oyFY+EG0WNY4XscnHfci3RX8gvfckSc1ovfWvV/pz33g
         xj48NdTi4qD5LPORAfgx8nKj0tpt1RlVe0iGyNWM0xnnRfyWTbfBBtjvLN67S1jo4sQj
         5mvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772674; x=1797377474;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6UqoEe6imcwrf8YhKuuFwk4+iZqjJRBAbO/RPqbiKFo=;
        b=Tp8inNkPzb5hu0c6nVFF5zwR+BvZhnqqif/5Kyp1RX1VxtdulpEJr9syI2WkyHP4iD
         yT15AVKcgOHwD/Isjfegd8FUO6wt4jqld6Q2KF/GYFU7vYLvkwV/7O7VrazlCM4MZ8dU
         6y6JMhtl6WSBVL/fsgne2W/NGn1yC4crznk0MjoY1Opw7uh0UobqCkQgpU20blzlPYKZ
         xN4PQ3BS5p271WtFQMJFAmbQ4cae+798vKSM/suOKavdhtYvelMYsAH5We5qdfae9GXy
         qwotkHU2iYY4z2mAeB8I+DmfDi0as1nEsH/+28AZ/k4e3zZ+9hHMQNoK6fEDGr/FqGme
         qV9Q==
X-Forwarded-Encrypted: i=1; AL+hErED91yclkBkJNV48tUtpmOpo8oo1qGftv9npzJui8e65BxwPn05po2hO2/su7YCOIIDlzTf4b8AUFaFVEM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HPQZ+aQpjDrNIC8niObzgsPw4VusXS6kR4vU4hrqRwwFxz23j
	U34qevpJtqeSqZuOw81GfyMeBfEwzp5yElPm0p4Bd95sksh5PLX9HJWM
X-Gm-Gg: AZFdTZe44nn2DRNgAKC17eMlCg3YwC9Orjh67kzYk9hXemkaNJ6SmSAmQzi1D3Bb0YN
	jahfIB0onZ3HmrJtN6Y2brO+bK0rSBYX9yeubwmniPoi5sTP9DF5wriJp2lIsXHgvTZlyASxf5r
	i7qBIm36BeHUjuCsDbjykTLVCxrEu3Y8fRtJdli9/LYdf6pk4MGYcDEh464sLmxAU6B1YfHdF7S
	PCX2f858tSbvcUkwJ9XnisgxFeECHjDnTp+BmRSAUt/kFoKPNSkhSSPbWzVeBYFNK/DAj6QS3rA
	AWp4v+HP9XAOQk107gJghVhTeTtSYY2RBgLDxWioNgSLjEtHkIGmnoxTtFPP74Bv/PBPvi6f44z
	JriaaBCSMYC6ELTOeZm7HtvYm+eJ1ra9oKDwkLx6usSAN+HGeoQmldHHrDdn7EE2lj3acGhsTjB
	6sILQYmJAVzLzcj5BeWyi3FQte9TrxHpbryI1LKTF+p8tuUnVq4fKc0oe6UZcEUt3sYd1hO4wUo
	dN06LGF3K7+9wMlQny4N/WZ04CIUvgj/7EVgjhhlaOLbZnlrab+C3nmAaBMlGvV2cZP1Fv6Aa0Z
	UswQn8p8gl7s0xfESjm2zoY=
X-Received: by 2002:a05:7022:283:10b0:187:c940:21b9 with SMTP id a92af1059eb24-1b5fe8b9a4amr528048c88.30.1796772673641;
        Tue, 08 Dec 2026 15:31:13 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66d5c8sm1898030c88.8.2026.12.08.15.31.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:31:13 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: linux-usb@vger.kernel.org
Cc: heikki.krogerus@linux.intel.com,
	gregkh@linuxfoundation.org,
	fanwu01@zju.edu.cn,
	huangwei@kylinos.cn,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 0/1] usb: typec: ucsi: acpi: fix use-after-free on remove
Date: Tue,  8 Dec 2026 20:31:08 -0300
Message-ID: <20261208233109.1134380-1-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ucsi_acpi_remove() frees the UCSI instance before the ACPI notify
handler is gone, so a late notify uses freed memory. Removing the
handler first is not enough either: ucsi_unregister() waits for
command completions that only the handler signals.

Clear UCSI_ENABLE_NTFY_CONNECTOR_CHANGE before unregister.
ucsi_connector_change() then returns without touching the connector
array, and command completions still run. The handler is removed
after unregister, which flushes kacpi_notify_wq, and only then is
the instance destroyed. The mutex is not held across
ucsi_unregister(): that wait is fulfilled by the handler, so holding
the lock there deadlocks.

Changes in v3:
  - Drop the quiescing boolean. ucsi->ntfy is the gate.
  - Take the mutex with guard() / scoped_guard().
  - Cut the comments.

v2: <20260903232121.271776-1-ivanrwcm25@gmail.com>

Iván Ezequiel Rodriguez (1):
  usb: typec: ucsi: acpi: fix use-after-free on remove

 drivers/usb/typec/ucsi/ucsi_acpi.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

-- 
2.43.0

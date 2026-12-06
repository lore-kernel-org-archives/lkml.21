Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796562786;
	b=37EMFgctrPLXSmj6Ow4cSQAnglZ2AnLkb3ypmxid7liLwObIbZ1aCP8YK3+/N3Yf6kru
	 x2c67VeWMHNgX7TTlQ5uRuTP4oCw2MxqmopbOtpXMtkn1vQk4uvybay5w2JG1h8GwbO8Z
	 snC/rJCzeNBPc36w5Acbatvo52brx45C2oq3xKHBCmNfC+3JxMkcOHhBpL8EZXwqGoCPC
	 UGCBU9X/kRbdtwgPxyGZ6ZAQPy4WkNLFHaxb8uk/o/cxgAf2rt7RgR2ogESimjOfdQSwB
	 pXoOAEFfuknnim1S/qN0stmFpqL+MpT9GywyDODx5BUKZfEzKimgmxyTnoPUJFm/5zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796562786;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spam-Flag:
	 X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=OFC/1zS2N4ji4AYFvk3QNDYObUMQz22EEpXirtIklEE=;
	b=w7/44KMrJ3ks0hdz9OtFMDKeh1QOnjW+Nvf0H2qZygcfWRhh+ZLfbuh/L4MKbs1qEm2v
	 8zhNUHuFxFx6jpKNOaDvAvfMce0z8ejutO4VrLOWhz1+6FcE/T9sK5Qn/QPLyPK2kHgfQ
	 YWD3mRWE9tX+ER8Fx5COxK1yuWmDi4t8EAw+zAZQo/qvPUWL/x6y113fEn7KGnx94nyMm
	 Pk5kT3TQ1WzoAhZH395z0WYqt7W0trjcEk1xj2TBnpaNZX12y4SKUXIcV7vsYuA+yZy41
	 8zmlwvtvIk4ZL5kaEY8jvyl9IhmbbJLLZhZGOWyEfsqpJ0nA28q6jwdB/s61ulKI00A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=YyhXRzCS;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Wm7IFhpH;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=YyhXRzCS;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Wm7IFhpH;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82AC6606A31F;
	Sun,  6 Dec 2026 13:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82AC6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=YyhXRzCS;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Wm7IFhpH;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=YyhXRzCS;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Wm7IFhpH
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 78DAD1F45A;
	Sun,  6 Dec 2026 13:13:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796562783; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=OFC/1zS2N4ji4AYFvk3QNDYObUMQz22EEpXirtIklEE=;
	b=YyhXRzCSoRj9CIFmelG4w2sWgSnpMeTE9xOH6W7KivSq+AxbWCdcw7U+eAHDhp5JW2rkkZ
	cIpDJJfS6Y/y/a1Xc1VUJ1c0aMZfi7cO1qrWZ9U4SNct/qXPT6GHLaIsH/u9Q1oDmOwvd5
	Pol9hQDh0WEMiIrVsoEhXXFEH6n653g=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796562783;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=OFC/1zS2N4ji4AYFvk3QNDYObUMQz22EEpXirtIklEE=;
	b=Wm7IFhpHWR0VJkUtGd2KYzVpI2UATKZtW4sIeyfjEBY4wz+Wl0CFMhhQ5V5DmWVPHAralm
	xqfANF4uWopF9gDQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796562783; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=OFC/1zS2N4ji4AYFvk3QNDYObUMQz22EEpXirtIklEE=;
	b=YyhXRzCSoRj9CIFmelG4w2sWgSnpMeTE9xOH6W7KivSq+AxbWCdcw7U+eAHDhp5JW2rkkZ
	cIpDJJfS6Y/y/a1Xc1VUJ1c0aMZfi7cO1qrWZ9U4SNct/qXPT6GHLaIsH/u9Q1oDmOwvd5
	Pol9hQDh0WEMiIrVsoEhXXFEH6n653g=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796562783;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=OFC/1zS2N4ji4AYFvk3QNDYObUMQz22EEpXirtIklEE=;
	b=Wm7IFhpHWR0VJkUtGd2KYzVpI2UATKZtW4sIeyfjEBY4wz+Wl0CFMhhQ5V5DmWVPHAralm
	xqfANF4uWopF9gDQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 235EB1352B;
	Sun,  6 Dec 2026 13:13:03 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id KcbcOl5fFWuseAAAD6G6ig
	(envelope-from <chrubis@suse.cz>); Sun, 06 Dec 2026 13:13:03 +0000
From: Cyril Hrubis <chrubis@suse.cz>
To: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org
Cc: lars.rask@axis.com,
	Cyril Hrubis <metan@ucw.cz>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Javier Martinez Canillas <javierm@redhat.com>,
	Marcus Folkesson <marcus.folkesson@gmail.com>,
	Iker Pedrosa <ikerpedrosam@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 0/2] Add support for Sitronix ST75256 LCD panels
Date: Sun,  6 Dec 2026 14:13:13 +0100
Message-ID: <20261206131330.1754178-1-chrubis@suse.cz>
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
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-10.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_CC(0.00)[axis.com,ucw.cz,linux.intel.com,kernel.org,suse.de,gmail.com,ffwll.ch,redhat.com,vger.kernel.org];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[16];
	MIME_TRACE(0.00)[0:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo];
	TAGGED_RCPT(0.00)[dt];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_HAS_DN(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Score: -10.30

From: Cyril Hrubis <metan@ucw.cz>

Adds driver and bindings for Sitronix ST75256 LCD panels over SPI.

Cyril Hrubis (2):
  dt-bindings: display: sitronix,st75256: Add DT schema
  drm/sitronix: Add driver for Sitronix ST75256 LCD panels

 .../bindings/display/sitronix,st75256.yaml    | 113 +++
 MAINTAINERS                                   |   7 +
 drivers/gpu/drm/sitronix/Kconfig              |  15 +
 drivers/gpu/drm/sitronix/Makefile             |   1 +
 drivers/gpu/drm/sitronix/st75256.c            | 879 ++++++++++++++++++
 5 files changed, 1015 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/sitronix,st75256.yaml
 create mode 100644 drivers/gpu/drm/sitronix/st75256.c

-- 
2.51.0


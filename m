Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771869;
	b=mdFEg0r/CmD1erD1mizh7weVOenYV7yawqkzMUV+cSJG/urozVJhk/5ojRgih6zh5/st
	 gncYzTvv/hJOeil6uEK1vAmlxQaT6cTIE/V9MlQTq+OpGP/P8Gjxr6eZuO2NoUmbKQYuu
	 4553kiDeEdh/5oIjezQKD4rweZH8iq8m2bkUUerHWN7eM6gjKAloEJ9a7yh7Ut/3VCRSx
	 DpbHTQxJmIcgTjfSXy7IeXyiWXDQz8E8qWyuyNe2OUtSQBAPwJj8iqpBAKG6O68JuSV0k
	 vUHl6qLJuul4JZ8sUoJ52hhrEdF+uia+ae5XPVKgxFw1oZNoWM+GtHJ0PvHA7FNQcQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=6uDpWoOyo1IA1dgFkBWfyDuw/oTcDmDiOX4xSVol7jk=;
	b=XeJasBp+B+obi1OYV/0mdp/t/iHOIJxEcAoVgs+XemFfGSGaElJLYYuLJscbTsALGVsk
	 L1tiFkiI5P1YNWnEKsspi5TUKa/T+phgyEF9vElfzlxSmbzFIjvgYx7mSn3ASYrz3PuW2
	 62Q4BVcsm9BIt7uB34K4Nf9yMb5gJjMzhkgZ5ex/VrRBlmSgtMoT39/ZazIin+xQEyvim
	 AvEcech5kwdAKtcAH1hantNYJcdnV6FbVTnNK77NIxR+vjIaTaI2VbayYv0PN3WS8K/p+
	 ekBBATXW0AI6B18yGzWQjrId/HNqjamoHauyuqVnp0/BONNP20uaSgTenUq7s0CW1kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VIuWqV+y;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830EF606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 23:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 830EF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VIuWqV+y
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8643093d8a2so328214a34.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 15:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796771867; x=1797376667; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6uDpWoOyo1IA1dgFkBWfyDuw/oTcDmDiOX4xSVol7jk=;
        b=VIuWqV+yYgpLsVVrQw4N2Ry5vkUKxnUO3yWe7Ix0pjcAsA+wlY00DD/TxG1E7CXw/Z
         aJRTLb5WeWXBMx2BBLvgYCqK1Rlym4+AVCJG088GMaDu3zpg2o6hBMLpt9+G6FiPU7Vd
         J9T/VZEh7O3TBpmCXE5Uk6xfoqtTVCM80MRKtHImkkvuYWki+Au84KP5VE7hzPIfENEj
         F4hD4DYT+oNj+PkqT9JPJmSMI2p1tLLqk3J3xQHiIg90riLU4oEqwG4Vs+0knV99YPQ0
         cifsXrxrkl+stpqHK7OxXCF+dgqowhAunJfjQLX8GCr9+c5RGLmyFUhJwhdC6jSTjqZu
         aNSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771867; x=1797376667;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6uDpWoOyo1IA1dgFkBWfyDuw/oTcDmDiOX4xSVol7jk=;
        b=n3kJNAk7TUNfJTM2I51QFAZ4fyPIl4uL6WkoWWqUz+jUDcAyDnv90KOFrUyXJLpldU
         7g6F/GXERkf+GTk6Zxj4hhMMU9Tb3TAwW4gc+ZgyUWCGYom+H4PqyMHLBkCtdXlURuVY
         WpwVwTe9G2pN0/ObVmRVi1yBOI3rJ+vHq5z13xFya3WnXpYFIo9/Ss1pQva2sMtsy2Rm
         2i+A3M2W4Y0CyiI2Wp3UZ4SrSAJrZ0earFjv5W00vhBLpBwtrei1nfie5g/tlW/tuqoR
         mXZjqrfjYE4Sn0DCoZSvAgTCSO+Efiz8UmNZjyJxV3lAcL7aIyDm1Cyb1CMOdZvGtvIV
         cUdw==
X-Forwarded-Encrypted: i=1; AL+hErGKGlfikVsf2t282dv+ZKBjKzijRxzvSMoaZd4wLvcu6ZlYFzO7+XNXuVvz9Bb1YXH8V79pear64QpdOTA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CYY5x52MibKlYi52q65jHLHDXgJ/OIlNft+cztFo1G+eFW005
	7BdPyLbO5UZrJ3udgujK0gHjF+FGnVbg8q6GK3DGiDsd+uj5Dlsg/yKzjygjWuFsgriK894r8lJ
	Nbw==
X-Received: from oiup1-n2.prod.google.com ([2002:a05:6808:e301:20b0:4f5:9441:17f1])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:5388:b0:564:3fe1:2f87
 with SMTP id 5614622812f47-57f93b4b569mr846034b6e.4.1796771867237; Tue, 08
 Dec 2026 15:17:47 -0800 (PST)
Date: Tue,  8 Dec 2026 23:17:39 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208231741.1857255-1-elkin@google.com>
Subject: [PATCH v2 0/2] usb: chipidea: udc: fix enqueue error cleanup and
 deduplicate TD freeing
From: Elkin Cruz <elkin@google.com>
To: Xu Yang <xu.yang_2@nxp.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Xu Yang <xu.yang_2@oss.nxp.com>
Cc: Peter Chen <peter.chen@kernel.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

Changes in v2:
- Patch 1/2: drop unnecessary hw_ep_flush(), TD_TERMINATE writes,
  prevlastnode hoist, and wmb() on hw_ep_prime() failure, and return 0
  directly at the done label, per Xu Yang.
- Patch 2/2: (new) factor the repeated TD-freeing loop across
  multiple functions into free_req_tds() as a separate non-stable
  cleanup patch, per Xu Yang.

v1: https://lore.kernel.org/r/20261125222212.1434148-1-elkin@google.com

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

Elkin Cruz (2):
  usb: chipidea: udc: clean up bounce buffer and DMA mapping on enqueue
    error
  usb: chipidea: udc: factor out free_req_tds() helper

 drivers/usb/chipidea/udc.c | 50 +++++++++++++++++++++-----------------
 1 file changed, 28 insertions(+), 22 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog


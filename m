Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944253;
	b=SF7CE/3qLvmgWIYi7thi35ZqB8zxvioHJbQT68NC8OocOmVSlbJdi71z+M+RdPKYdvcr
	 67S3puVs0KdsEupUSrJ/dZV0rrc9WhvsW/8gfKIuVZ4RB9ruOijZv5WbDgTswyzRhbpJF
	 wRLnHIBhI8LGv50kGzOs7pJHbGjAGaBQyoArXUyi/Ko6UlJGUnM+L/C6jK9PQHZPMyPJ4
	 dalQWO1eUdC9KfKH7N9xFm9cZevdueLY+6vdu8kBBNjogmtTjQhfNlrnuDhAzjoRFYX3u
	 s9pWZhiPV1wPzpKGc+exuLCStJop+ob2/2UukspyyjI0tGqGvQEgozdc9w/8TMdu3hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+oQVP8oz4mHVap1FVvTmlHdhRjX5o0YPGDX+MKrE6Y4=;
	b=UjpGchtbwTO02WF7ZZHUwJON5BzbQ2Zm8ux764RigJS3XtJd2gJ2o0pyNZQ13X6NMnW5
	 D2XDlr31lZ+yVumi7TQrtgseXnPGbJ1NXusKXWzv1JAabaITh9XW5HtkwpFlKC5YfE25b
	 XU5gzqd+VEC0dWZO9YNewPGHMB/k1uwITYZyTPapgFpUEOrSTDiUSkO2FE5d5Oaok7M0z
	 XS3E7KCrP9TrEVcQTSUSohHdHzKizohZn98e/7U8ERMbedlHHNxaF+1hn84s6sllzdvuQ
	 iMphfgekS4HGTyOJgc7BJtoO8XWo6+1C+AtIuwF23DjoTJuJfby+KUD6w3XISq7ClHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7QBp3rQ;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11DA5606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11DA5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7QBp3rQ
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8eeedbd7ae3so368312b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797944252; x=1798549052; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+oQVP8oz4mHVap1FVvTmlHdhRjX5o0YPGDX+MKrE6Y4=;
        b=l7QBp3rQ21iKubyJNibGbHcWW8r4/BFXZrpMQJ4axiUrhO25Euq/jU51MUhJXRdojd
         HxqunhbQBzbGt2lQ1UGDVMck+ezItoWEUQcpscUZDBm9QXytMgSi+ORckhlFEp0dx7C0
         LipXvA24UJDEVg8+eRt5mp46/wv27KMj+kFxqr3Vht4OWz9OdVIj7Dq3W0+MYb5mxAqE
         6c03AuPHMTjhVQV6bzr8I4x3MfXWd+lHN7sjYF7nq4u+7ZQbler2hOScqfgSKuPflZgH
         9yNcSyXiVXIjKdqKykp8nldNLsYn8DJKQhM820Vr6DwKrlXvaKVp/sdpx/e/bI34o6zi
         Pvvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797944252; x=1798549052;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+oQVP8oz4mHVap1FVvTmlHdhRjX5o0YPGDX+MKrE6Y4=;
        b=qPSWVPMpRncM1n0OvYCRlJLCGokQRcPCIAzsE/ZnJ/1hd5wRqIR1d0NrzGvib+X36D
         M3ljIoDyH9tPYUywXuiIELtna/rT8qlK1vPQa078uOWF0lfbmULAOzkXJt/Hsb7cwRQG
         16Q/EzzJA7l25N1ZtwevhZyIVL+RqzE74d2WAzpAzrOJXyH2cyhWt3ii8OtzZgz7NgYe
         Uq5Ai9qkPsdJ52a2h+TJz9GyR+CmyIRatquJmXMaHyBf39snUOT0bW4pMpJNCuEwTIOk
         k1KobTiTqmOdJIyLS0bt3kyQ1a1wRmtYa9hVO71BqKNGKDzxbQnH1ImEpbPZxF8sK3aE
         pjjQ==
X-Forwarded-Encrypted: i=1; AL+hErHFJtnRpDQOoiNCNKPRGGUlcAAH+iYBtN9q1eNc7YJsX+Owl25KpvJKzqzMssGwoNlrabNaNxvXe272X+s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCt+QXtnpfr5/1yGZ+jfphRhqiCQZtzaOEC3Z07mcWs7ED7Y/Q
	RDNB+FKFb26WE7qYR3fSnp9M97e1I9SzO8yVFprh78OuaSXYlxrxQ/M=
X-Gm-Gg: AZFdTZecR2S1sneD0Tslamp+Y2uYg7J3VwNzaElFUo7dV3j3nADzP7hMmq/avnXUFsV
	9XANOfFoG9lEl7a0EgPpKrGNMvuDfrhgPR+PcIvW808cpggHM1M0BU60setwXBqbTL83y1KWP9W
	zdTauigKNMsztb3oe5fD+8ZmaS02UuwbmMWNyno3tcNN2pRZag12odYh2NhXII7x1E0pwqdjf+w
	21U8zOpc74gIunNpgw/PVwO0mDS9M96EwGl58pxBlQHWZoXkZGEgTQW/7yOXp5mIkg1Fq3NEmHB
	QoaPHE/fy4/9JRttUrWKw7/vqXrb0xKwhCdZdZ78ZwD05oyGyeHdo1jqAhbzXkqvFudvHKsjurp
	+p+HMwztrqKCc7HFD6y5JTvNzWuOz42nJqBoErv0h50N6o8pVhWLC7uvPXa0SYI6LFzQiktue9W
	i6gPzdbSK2s93xz+MXrar4K1xkOsra2JzMsorDgWFGIWUqA/9NxD2aurJpURnowe6MUM3b5I6Bb
	T+2O1PiQPOJ3wT60+9yQTnU90LocLewtfkAlCrUzAFMTPV969ku1SLb0Z4JDcjtVBzEZS/umTyv
	7HrgFytwP44OOxfuCwl82LY8xNXSgr0nMA1ON//vvuo4kufRET2NUXxYdA0mNQru9ZGdV8dZ+4H
	a4GzgwYecSVSks3KO1iP9C5yxmSQztgKsVDE=
X-Received: by 2002:a17:90b:2686:b0:3b9:8f72:7f03 with SMTP id 98e67ed59e1d1-3bbbbbc76e1mr1637190a91.56.1797944252090;
        Tue, 22 Dec 2026 04:57:32 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:2dc7:b03b:1671:e534])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm16872084a91.16.2026.12.22.04.57.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:57:31 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	linux-serial@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] tty: hvcs: check the tty_port_get() result in hvcs_get_by_index()
Date: Tue, 22 Dec 2026 20:57:26 +0800
Message-ID: <rc-900-20261210-vc-427-50f92d8d8a3a@gmail.com>
X-Mailer: git-send-email 2.50.1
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

hvcs_get_by_index() ignores the return value of tty_port_get(). An
hvcs_struct is unlinked from hvcs_structs only in hvcs_destruct_port(),
after its last port reference is gone, so an open that finds it in
that window takes no reference. hvcs_install() then uses the
hvcs_struct while hvcs_destruct_port() frees it, stores it in
tty->driver_data and later drops a reference it never took. Root can
hit this by removing a vty-server adapter (DLPAR or unbind) while
/dev/hvcsN with the same index is being opened.

Return the hvcs_struct only if tty_port_get() succeeded, so that
hvcs_install() fails with -ENODEV as it does for a missing adapter.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: powerpc64 (ppc64_defconfig), GCC 14.2, W=1, CONFIG_PPC64=y CONFIG_PPC_PSERIES=y CONFIG_HVC_CONSOLE=y CONFIG_HVCS=m (object only, no new warnings).
Not runtime-tested.
Trigger: an open of /dev/hvcsN racing the final tty_port_put() of the same hvcs_struct, e.g. root removing the vty-server adapter (DLPAR or unbind from hvcs); PowerVM LPARs hosting vty-server adapters only, narrow window, both sides normally need root.
Found by our LLM-integrated static analysis tool under development.

 drivers/tty/hvc/hvcs.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/hvc/hvcs.c b/drivers/tty/hvc/hvcs.c
index b94d59fa3627..43179072fb47 100644
--- a/drivers/tty/hvc/hvcs.c
+++ b/drivers/tty/hvc/hvcs.c
@@ -1037,16 +1037,21 @@ static int hvcs_enable_device(struct hvcs_struct *hvcsd, uint32_t unit_address,
 static struct hvcs_struct *hvcs_get_by_index(int index)
 {
 	struct hvcs_struct *hvcsd;
+	struct tty_port *port;
 	unsigned long flags;
 
 	spin_lock(&hvcs_structs_lock);
 	list_for_each_entry(hvcsd, &hvcs_structs, next) {
 		spin_lock_irqsave(&hvcsd->lock, flags);
 		if (hvcsd->index == index) {
-			tty_port_get(&hvcsd->port);
+			/*
+			 * hvcsd stays on hvcs_structs until hvcs_destruct_port(),
+			 * so its last reference may already be gone.
+			 */
+			port = tty_port_get(&hvcsd->port);
 			spin_unlock_irqrestore(&hvcsd->lock, flags);
 			spin_unlock(&hvcs_structs_lock);
-			return hvcsd;
+			return port ? hvcsd : NULL;
 		}
 		spin_unlock_irqrestore(&hvcsd->lock, flags);
 	}

base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a

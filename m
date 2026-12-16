Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416622;
	b=3XCI1OPUoeT7aAtZzqzSz6CNNnYlvFENmApRRyPNKsxyziGZwdUwqeYSIn2WygaQtnCH
	 awqHmm6IBZoCOEkUgu28nYKBfx+cg811CUhYUhkjN6dkyKuVVWon4GZd7wVAWXtOEg9f3
	 GSj9aFS547KcGTbB21PgcTw3B34XLbcCBb1Tp/GeoQpENHUxfEwwDMf7SmHjjlIL/0ee5
	 t0koy0CtbEqvT5k5J7qrzLRysdZh/Ld5UqK5pufVpiYPpMDWvT0cWSpC3xf0tE84L2PLy
	 OvOyB4elFxK6eY+GkLLDq9gLMs0TymFr+l+GhWica2IZ+Pxr+8uM8N8rOwRf4gUvxtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=w9lzr5hNEn0jZGEgub2WBEXVIq3J7kueaI0b8/lcg+A=;
	b=ukLISLMu53hSiBj20pox92mYdUQhR6jMEwSRzgl/Wrb3B793QxdimGHZRGdo7wOM2IIz
	 a0GuMLqAnCaMW1sWYxZv8c8Jokenv41Z+e0Dc6TMR58gGqD2hcuWth+CSQnr5WJ2eHH9U
	 fthBwhXpIqvHIuPiCBvdLt3TSmVuxgswOGPRoacN+uNvC2gj/0tk0Q2KE/VKB78VA6gRB
	 wdGHgdin8mKEJsJzMA6sOqkx445jnZcitMPzphwuE992JV2VMvlyw8e5nvsQYGdqJuBrV
	 x1TOYRoIRNKG2OnlnLjM2kDDSaTxdKbvuo7D9FDoLPtGQjtBAEbg8dA0NuxEe8TzG2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--stani.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="ZG1jz/RB";
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC0E8606A33A
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:23:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC0E8606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--stani.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZG1jz/RB
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9243bd38af6so7703416d6.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:23:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797416621; x=1798021421; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w9lzr5hNEn0jZGEgub2WBEXVIq3J7kueaI0b8/lcg+A=;
        b=ZG1jz/RBusGXu7v2tVruse0g82EPLB6H7KFLtZ3Fc0qQ0krwTsi9YvZXBgiCNYlvRe
         iWpmJ1iNK/UzbrqHFAHxzPApwEokF+Qzvg3LrSctTFNq9OrnQrUpmjnsEvAJrn5E8fYA
         V8Z/FHX0zffR9cANc0RCk8Z99bF76AOwFw+nUkWb1ylaO3EHmJ6lIRJ6lxHD1W/JMjbo
         CzpCEQBymBPaltmcfslLI/+r4yjjvS0ZBE/OHc6AF/ShuI6MnervHoKcuQe+Ces1xnSM
         ckdVyLG/lBj3ENfNDAN6GFXOLK21LlxW59PSXJt84FILtKfHcn2Dhnhd0gIjhOb3MJb4
         AkLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416621; x=1798021421;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w9lzr5hNEn0jZGEgub2WBEXVIq3J7kueaI0b8/lcg+A=;
        b=DeJMYSRped5UQN1SChnFdI14Ijn6Yby1o/oDfRRvTtYFz3ynijiW7aEh94ap5AwD0U
         myvdcfeCFN2DP6jP96ysPlV4VEJ24jIJnSaTEtQJSQma13FpplK0bofELzIUgUhQHtQT
         PFpU5KoOz3UjGl0wfsi8UavWi3CerRzmEYWv+OvCreEi2JF0k/0mt4tnWHoOmTa/Ojdz
         K0Zxt+vtXDShT+xz+vQY0w5Bzj/hN+CAQFcUDlWX8eqF3BrEnJMvdXozgWNIp3gOOtOV
         T3kINRMWT//X3vy7eP5cx0HD/IFzEHjaFGeycQAU1mH6IBtu6H30aJbkF/4zug5IY94a
         X0Yw==
X-Forwarded-Encrypted: i=1; AL+hErHD+Vos2TFDe5acQFFYS/brpC8WztEvWg8WcJNEcUqWpFA95RDOxPLWVlDtlkIR3XY6oaWn/M7p2VDzTD4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6n/sCAx+DMm3hyT+lFUHlpnRMJ3H77UBcnhU7dUceUpdwmuiu
	WqNuSbFRrY0NTkU8odYaY0NHLc6aNvCQX8iKTqHj9QviPs0VhnlGyej/LpIG0wtNbzG/kHY21Qz
	vCw==
X-Received: from qvblr10.prod.google.com ([2002:a05:6214:5bca:b0:921:2874:e15d])
 (user=stani job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:5782:b0:924:39bb:3887
 with SMTP id 6a1803df08f44-92439bb3c68mr22198876d6.27.1797416620458; Wed, 16
 Dec 2026 02:23:40 -0800 (PST)
Date: Wed, 16 Dec 2026 10:23:19 +0000
In-Reply-To: <20261216102331.1525250-1-stani@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216102331.1525250-1-stani@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216102331.1525250-3-stani@google.com>
Subject: [PATCH iwl-next v2 02/14] idpf: wipe mailbox send buffers on release
From: Stan Iliev <stani@google.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	David Decotigny <decot@google.com>, Madhu Chittim <madhu.chittim@intel.com>, 
	Emil Tantilov <emil.s.tantilov@intel.com>, Sridhar Samudrala <sridhar.samudrala@intel.com>, 
	Brian Vazquez <brianvv@google.com>, Li Li <boolli@google.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, Daniel Zahka <daniel.zahka@gmail.com>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The mailbox messages are freed with kfree() once they were sent, or when
they couldn't be sent. Some messages hold secrets, e.g. the PSP TX keys
inserted into the SADB of the device. Free all of them with
kfree_sensitive() instead: the mailbox isn't a fast path.

Signed-off-by: Stan Iliev <stani@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf_virtchnl.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
index dac1d9fc4ab1..f11751d7b063 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
@@ -129,7 +129,7 @@ void idpf_recv_event_msg(struct libie_ctlq_ctx *ctx,
  */
 static void idpf_mb_clean(struct libie_ctlq_info *asq, bool deinit)
 {
-	libie_ctlq_xn_send_clean(asq, kfree, deinit);
+	libie_ctlq_xn_send_clean(asq, kfree_sensitive, deinit);
 }
 
 #if IS_ENABLED(CONFIG_PTP_1588_CLOCK)
@@ -218,7 +218,7 @@ int idpf_send_mb_msg(struct idpf_adapter *adapter,
 
 	if (err) {
 		if (!libie_cp_can_send_onstack(send_buf_size))
-			kfree(send_buf);
+			kfree_sensitive(send_buf);
 
 		return err;
 	}
@@ -230,7 +230,7 @@ int idpf_send_mb_msg(struct idpf_adapter *adapter,
 	xn_params->send_buf.iov_len = send_buf_size;
 	xn_params->xnm = adapter->xnm;
 	xn_params->ctlq = xn_params->ctlq ? xn_params->ctlq : adapter->asq;
-	xn_params->rel_tx_buf = kfree;
+	xn_params->rel_tx_buf = kfree_sensitive;
 	xn_params->timeout_ms = min_t(u64, xn_params->timeout_ms, timeout_ms);
 
 	idpf_mb_clean(xn_params->ctlq, false);
@@ -264,7 +264,7 @@ int idpf_send_mb_msg_kfree(struct idpf_adapter *adapter,
 	int err = idpf_send_mb_msg(adapter, xn_params, send_buf, send_buf_size);
 
 	if (libie_cp_can_send_onstack(send_buf_size))
-		kfree(send_buf);
+		kfree_sensitive(send_buf);
 
 	return err;
 }
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


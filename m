Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946090;
	b=O7W5VxipyGcDVV2NlXJKnQs9cs+avRcwGCaxXWRM/tPJJlGRoonGumgzEtf1WRaaGUTo
	 BKxVwuUr4nX3JoSK5Sui40vxd952ZDLqDRAMpe18WIe29XfoEAu2YwJ92ikyXT8XKgyVA
	 psBNrMFvRtdVRYe9wCEXuAZZ440nuzLIi7tRmnXXPSrMLID+Ix/Z17j+IJkQxA2XnlwNu
	 M93pbLIieY8J2DbcXVY0qNB8y/xw5u4OaEvfV53C9wYvTcBUNJYn4HjWr4AKpwJu3AxUM
	 VN8yL8J2+Jega/0meskO7Njp6y+USTIYA5oMBMvGxsf2ONjTmcby8vAXVv/3Kqsw30Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946090;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=akP6uw+Tknft6PEBQ0WTgp7JiLgGWnu6KJ/Sjt4A8ZE=;
	b=0e/+sHMNTClQ/bEPAMENgL+nMrJSxdMTEOAuiChg7zBZvgHmXFy5gBG1sPecCsXlt80R
	 fJJn+d5kvuJN0NFR1SVCZlgLJxAWLRtZeMG8C+7OHGx2dgUQjWL0oCellJ3IiWblnchHy
	 rr1y/cFxZKYuLcmkfDecMekbupb1Nl6B0cEIO2P/BFiM9s/Ra6qXqjkKkkYDcRK9tggzk
	 RuCkXDsv69bMdWX1a0842vFby0/eka8zQtD6+49Vs83WDM8h1MfSAhY3u8sDkroY0M0b7
	 ZVph0u7AkJFEpYpz/P0I/ZZD9BntqT10lkGNHdwYzwxAApjTl56Sjhm8FkfUOSuSiyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cH1WLTpB;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED396606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED396606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cH1WLTpB
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-33e48934fa8so46686eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:41:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946089; x=1797550889; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=akP6uw+Tknft6PEBQ0WTgp7JiLgGWnu6KJ/Sjt4A8ZE=;
        b=cH1WLTpBaZABgzcNb2ypRw2KfvqaikbLplVUNbld6ihNZDM+YHHEUbl9P1MTZE6v8Y
         KYfx8suiMuKorpp7qru2ha0QBtxK1cJLG3ldon7Cg61s8nHEdLaty7VgVDzqT4WzvFDV
         HFkpMj8pj2JXQt4Oyjvbhccsn8S2GC9MNJ/GyUtxCEneRcRCqrUWf/So1xLZK5iAlgBu
         4NnXF8EtNNBgEgv/eUHe9K7ABcBYn8DlIjfUZZqMS6UuzibPh7eTsBfmq8NvmtTBHfxe
         tWGlr5CVlY+CZC+JphT82MqCYx1us4xYZAwV5BpptgJPpUdunkegaj/n+A06lVLOHDRH
         xo0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946089; x=1797550889;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=akP6uw+Tknft6PEBQ0WTgp7JiLgGWnu6KJ/Sjt4A8ZE=;
        b=fjQzD03XC0yy6AymJ5LsMKWlwQPIX8k7dNQ97tcnnC7zuRTxBAuYbcjaWFQr1FHP95
         oDjbi2YikmkQHpVQxAtO3HkgQ9nJdJhQrRgY78k5Ls+jn1Cy0fwXFhsJuEDpGfWhK/Vh
         3d8LY4CHucQGms1dcImVmMw1CGm/NpDblJ9/RDCW14g0wwdUnjRuSyzLY1g8bTRmMzDg
         P79EoAGFmw7oE65AmfsJnZTpC1nCNWTSLjWM0S9ZFPKvbO1SVlA5+k+WWDWENUoeYjnO
         U0+vJktHlSXPEv3OcHQfiRUPnUFEJm/yfdPGpbxVwLmS2SSBMDykDS+7hUSNZv5/NoVr
         y8Jg==
X-Forwarded-Encrypted: i=1; AL+hErHMVgE123/npYzdqnrR4H5ttnOV1kaHwfILdsa/LDUOnUJmLrq2hj41RbVciHTDOxqCivmJTG95LRFKMF8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEoWdRVjfDcQ9cOGBxOzkolGJ2/QHfWYQq51eZ8qK5AnRF8KqZ
	mKuNCx8EU4quWBtxlkayVvNcnEj+eFY8p52Wd3unpYPiSUNZUcZpSN5J
X-Gm-Gg: AZFdTZc9BIQ5Ga7B2HXsiZ67/BcLgwqOl5GferT1G0DRV7JQAUlwk9qA5sKjLyafeIZ
	MlfadLG9BHNFveuafWZTgQVZ/bXVorSOfOvKIICE2FYP0QXgfkflNDBLH+HU3WNfvCWq0QbH7Iu
	Up0h5fN6NMVx+bZ238cbh2TjwIrLYq/Fh3AewpTSXvaA6cQu6ZSh+YFS5fL2mwJM2v3kFUgjZGM
	ttRw/3dY9AziIKkPalOJcDxgJBb7OWKLBqEVJ5goSGlDqsqftZZnVKI+Ms7ym9rtQGxf4rSVkqy
	/2XBohPt3dyIyxXrRSWJK0CLxmb3jG2D24wH6c3sfIHKQo9fQ/uxXd0f4P11SNG6atZNBa0UIiX
	p1K3IBVKW8yiRZ/Vune2rxrY6ts+4wE2kMwD8SrY8dshRYXbrPTRtkPoWzcPikxviuCZuqfxyK5
	OHdr15YWZNS61eRQW+gq+pUMHvMXiT0Hhx2Uv731LddVlIh+NiiMdnlKJPIvIV9KvttzmVkCeTp
	IQj2DYrouwCn5zkyZlL9dC9jSWDFvz7HaEZHUvK4Tsf2dU2FT09oaBzq+Lh2ANqKDBC2eRlrKXB
	FO+wuDmm7viu0dUoXYpSVjTcPEO3v/30AGnHAU/W6IQzKU0FWhGwcFeCX/6swXimiE3HRaiucJj
	BU5nbBMIA0iAxVJ3qoe2rmK4xwewyPikbw4z1lMZm
X-Received: by 2002:a05:7300:7c18:b0:387:49fa:acd with SMTP id 5a478bee46e88-389e36e3976mr724273eec.41.1796946089006;
        Thu, 10 Dec 2026 15:41:29 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e46e4dedsm1384339eec.24.2026.12.10.15.41.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:41:28 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	mjguzik@gmail.com,
	dai.ngo@oracle.com,
	zhaogongyi@bytedance.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	linux-fsdevel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v4 2/2] filelock: add a tracepoint for refused delegations
Date: Thu, 10 Dec 2026 23:41:08 +0000
Message-ID: <20261210234108.29596-3-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210234108.29596-1-dennylin0707@gmail.com>
References: <20261210234108.29596-1-dennylin0707@gmail.com>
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

...to see how often F_SETDELEG is refused because the inode was
recalled recently, or looks like it to the bloom filter.

Suggested-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c                      |  4 +++-
 include/trace/events/filelock.h | 22 ++++++++++++++++++++++
 2 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/fs/locks.c b/fs/locks.c
index c6c5558e7e49..2436dd2814e2 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -762,8 +762,10 @@ deleg_open_conflict(struct file *filp, const int arg)
 	list_for_each_entry(fl, &ctx->flc_lease, c.flc_list)
 		if (fl->c.flc_file == filp)
 			return lease_open_conflict(filp, arg);
-	if (deleg_blocked(inode))
+	if (deleg_blocked(inode)) {
+		trace_deleg_blocked(inode, arg);
 		return -EAGAIN;
+	}
 	return lease_open_conflict(filp, arg);
 }
 
diff --git a/include/trace/events/filelock.h b/include/trace/events/filelock.h
index f11284be01ea..4b2099466875 100644
--- a/include/trace/events/filelock.h
+++ b/include/trace/events/filelock.h
@@ -275,6 +275,28 @@ TRACE_EVENT(leases_conflict,
 		show_fl_type(__entry->b_fl_type))
 );
 
+TRACE_EVENT(deleg_blocked,
+	TP_PROTO(struct inode *inode, int type),
+
+	TP_ARGS(inode, type),
+
+	TP_STRUCT__entry(
+		__field(u64, i_ino)
+		__field(dev_t, s_dev)
+		__field(unsigned char, type)
+	),
+
+	TP_fast_assign(
+		__entry->s_dev = inode->i_sb->s_dev;
+		__entry->i_ino = inode->i_ino;
+		__entry->type = type;
+	),
+
+	TP_printk("dev=0x%x:0x%x ino=0x%llx type=%s",
+		  MAJOR(__entry->s_dev), MINOR(__entry->s_dev),
+		  __entry->i_ino, show_fl_type(__entry->type))
+);
+
 #endif /* _TRACE_FILELOCK_H */
 
 /* This part must be outside protection */
-- 
2.43.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798329283;
	b=NezwcM//Ocw3zYaor3hKJxIG4ogZxew6ExVH8VvR0Z9Qyo44Xlx28n20zBlEj1RLQKwN
	 6rl1zAaGRBYdd7YOqJGwF152IiqYzY8g/0/U1OUuFyIhwsN33+2mZz2JYsuflkgtuwIyz
	 KXCfiy/GfzyBLhgJJkdM7y5WZBf2EWuZ7r+EE9tH3M15roud4VfOfT437URwP3zdFoUxR
	 Gkeezi6KsNQMkPA7hiZLsjZvbZhJDzXt/SyNaFdFEZ8uCagF+M3k7t2R0nHEl1S/NvfGz
	 ueUxzZ1dJZltJSzxE9VHG3l062gWfn/NTdGfZ00v8tWkok13HBypQWZ8H643fQhtYPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798329283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=asDrIHb9oOJU15DNWz+bIhmHkn30DlcwONbdLicjbQE=;
	b=g39oHhKWwD8tfqSi85x/NrKT61ZtbRsOfMu0pbU4lF2dMGHd6Hx/G4+Lf5c5lZ24jT6i
	 OshuqS9+BHPXx41avL8ScpSfVvzztPcEA6NVxE07fTO6Ib5/nWDyh2aD4RwJNwoL+Ls3V
	 wIwxt6ARA2tws+g3zF012UbauTpWnrL2Fo0CeW82b329HTJOcFi0OGXubUWjS4CaRFJMu
	 3RdvD4w8ggRrOHdEYDsrwS9tNtb6E2ZuCES1MXTcBTau8tuOf95Ev43owxO4NR8/RKFM/
	 H7WIpitIchRIpgEdzKLVIfdW2eXjp8U73FwH3+ndLN4NR0iVYeMAnFBcCKA6u5RO6/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zACzR/5l";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46EE5606A320
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 23:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46EE5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zACzR/5l
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33fb4680717so6983737eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 15:54:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798329282; x=1798934082; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=asDrIHb9oOJU15DNWz+bIhmHkn30DlcwONbdLicjbQE=;
        b=zACzR/5lCp2Qks4uDv3VVIQb3BKmczRBb+ITUwXUM0v75FnFvGwjqsbUmSgf/uYyiF
         y/zOhKN275VSltAbCBZ9qSSDJAyyKoWciwys2Euh6FzbgWVBefjbCUM15TQTsdcD1HNu
         T3fJwo7hVlHYSwRRur77ClR5YPDog+UZFoqOAq4YgTUrJkBo93n/Lxd8juwmiFLuPa8S
         9fMBSm3e/2XVGVykkCG+BFGuu3tidfCDjsvTxH+2nduyktnCI5ZHp6ELrhC84jTF7jt7
         lH5TBm2NwRbhFsJcE3tzlMRQiuYM0HrthE2AjLAZ5Zzj8Q/+pDBFFx/GVH1mW99tiwDX
         NCZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798329282; x=1798934082;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=asDrIHb9oOJU15DNWz+bIhmHkn30DlcwONbdLicjbQE=;
        b=FvF2erQlcX4G1AlN7aSM+B0ZX1oVg9T3fJCf42aTZbPOw2bec/a4fP1B6S4o/v8sqX
         VPX9GpQwN+WdmYFEXjAJQk7P/m6jGCz/Co9hZEzIhTkLDltIwIdQTENsE++o3mnEnduX
         MW7DcgKIic7nyySybcmp+2Yjr7tOY3DbcHv1S09Me24XoF9PMyjSh+dibDTAX2mGADS3
         zjzALIR1AAMIial7Wi7NkviK0uzKlwUTbPTD086GBblw+Egk8v8UkIg+t81E4WoLpZ1x
         wSKlt5BGxl1NRKPRR4xEd3eDzbY+SvwIPPftnXD5BVOxCbI2gdNLtYQS4kVAiDoKR2C5
         Smtw==
X-Forwarded-Encrypted: i=1; AL+hErGfrRklU0HYrdjaXkrQBD0JFN0gOz6t5p+U7ToJmDcH1XdQWqzQ/k0Hd7gtTExQGTWong0a80SVkZ0l02Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkN/cJDUFvQjXL4sHkGxrvNMNgupNznLGBRUCBShrDUGdf+bR7
	SuaUW7F0X1oGxDSOvpXnB8jHEQcxj4tVbEwd8bJF4Xknf6HUSuMoE9rK
X-Gm-Gg: AZFdTZfVeLyo5zLUgIYqFNdCC+2cIS9OxtirHCQZWgSDbm2/vv+dBLgPT/GNuKsW3Lv
	/xcKBvNg8kooSbrrLbo/w8jaUfHT0SUXhTFAn94aChTxtfrXLsPcurPxgTvxQALdRyx1ZkOhCgk
	mUUohYuN08dQe2ZDRKfa1QTCfHOgOjkzL8dnRM811qMR+ZF2bSFFuzdlLE6pRC6gQEZ8fj9Ki+H
	FUmaHL3NOAeDtkKnz8VHYlf2IbIW/eSvz6Dsgq0CqDYrdSJuRclOZ6miBCn7fFmujVj7W7shJYq
	/UiaERaUGMIkKVIWJHJ5nkpDOP+j+TIkpwY+5Zu/x/vDnd1D34B9EYmUd4bPHyYubEt/hV5PWe2
	HcdZeVqvSHfIs0Lc96AH6wXyCmKdgxUZtNXN/YGX42GwQB0egNAW15U7+m4+F5FypsgnK/uWOlz
	IR7gURtJuU85DhhMqtPhwWyNF7t75xb6ULkSaBsbG9MSjTGDTiBq49LRhx1OiAaZOwbgTX5q0Ad
	ViVAzDGBCiTmRGLUptu9AkwrPjLJLy3H/4xZiwyqbF7crTfTkL7g1nghjcb1CaGc6g/c6kQyiT/
	TNBE+LGE0wC5LpIjo8Ndm5PdU7ltcuMPZHiWzeNi4ynyeCgrDQD6dGjCZTPlKlZ6B2sgFvcZgQE
	psV3EHtpiDFPuoispf5dZXK5hv22a9p+L7DXtsz8fUwnBOSCDbfsPabAnr9SoQGDI9i41WVpYLX
	V51A==
X-Received: by 2002:a05:7300:fb85:b0:38a:c08d:78ea with SMTP id 5a478bee46e88-38b27b00436mr24219665eec.32.1798329282221;
        Sat, 26 Dec 2026 15:54:42 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm34998767eec.8.2026.12.26.15.54.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:54:41 -0800 (PST)
From: Austin Schuh <austin.linux@gmail.com>
To: Xin Long <lucien.xin@gmail.com>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>
Cc: linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	linux-kernel@vger.kernel.org,
	Austin Schuh <austin.linux@gmail.com>
Subject: [PATCH net] sctp: take the RCU read lock in sctp_bind_addr_state()
Date: Sat, 26 Dec 2026 15:54:38 -0800
Message-ID: <20261226235438.466890-1-austin.linux@gmail.com>
X-Mailer: git-send-email 2.47.3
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

With CONFIG_PROVE_RCU_LIST, an ABORT that arrives while the application
is using the socket can trigger this warning:

  WARNING: suspicious RCU usage
  net/sctp/bind_addr.c:419 RCU-list traversed in non-reader section!!
  1 lock held:
   #0: (sk_lock-AF_INET){+.+.}-{0:0}, at: sctp_setsockopt
  Call Trace:
   sctp_bind_addr_state
   sctp_sf_do_9_1_abort
   sctp_do_sm
   sctp_assoc_bh_rcv
   sctp_backlog_rcv
   __release_sock
   release_sock
   sctp_setsockopt

sctp_bind_addr_state() used to take the RCU read lock itself.  That was
removed because its callers were thought to always hold it, as the
packet receive path does.  But if the application owns the socket when a
packet arrives, the packet goes on the socket backlog.  release_sock()
processes it later, without the RCU read lock.

We found no way for this to cause more than the warning.  The backlog
runs with the socket lock held, and addresses are only removed from an
association's list under that lock.

Take the RCU read lock in sctp_bind_addr_state() again, as
sctp_bind_addr_match() and sctp_bind_addr_conflict() do.

Found by the tests of our userspace SCTP message bridge application, on
a kernel with lockdep.  A small program that aborts associations while
other threads call setsockopt() on them triggers the warning on net/main
in every 20-second run, and in none with this patch.

Fixes: 3cab2afb149c ("sctp: remove rcu_read_lock from sctp_bind_addr_state")
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
The fix and this message were written by an LLM coding agent (Claude)
working with me.  I reviewed them before posting.

Tested on net/main in a virtme-ng VM with KASAN, lockdep and kmemleak:
the reproducer above, sctp_ifwdtsn.sh, sctp_vrf.sh, lksctp-tools
func_tests (v4 and v6) and the bridge's own tests pass without reports.

 net/sctp/bind_addr.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/net/sctp/bind_addr.c b/net/sctp/bind_addr.c
index 31737f144c7f..0b20dac2df1e 100644
--- a/net/sctp/bind_addr.c
+++ b/net/sctp/bind_addr.c
@@ -411,19 +411,24 @@ int sctp_bind_addr_state(const struct sctp_bind_addr *bp,
 {
 	struct sctp_sockaddr_entry *laddr;
 	struct sctp_af *af;
+	int state = -1;
 
 	af = sctp_get_af_specific(addr->sa.sa_family);
 	if (unlikely(!af))
-		return -1;
+		return state;
 
+	rcu_read_lock();
 	list_for_each_entry_rcu(laddr, &bp->address_list, list) {
 		if (!laddr->valid)
 			continue;
-		if (af->cmp_addr(&laddr->a, addr))
-			return laddr->state;
+		if (af->cmp_addr(&laddr->a, addr)) {
+			state = laddr->state;
+			break;
+		}
 	}
+	rcu_read_unlock();
 
-	return -1;
+	return state;
 }
 
 /* Find the first address in the bind address list that is not present in

base-commit: d1073e098336e9e00a8621ca7b39ea029e87bc31
-- 
2.47.3


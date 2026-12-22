Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969716;
	b=QY2myJoj1AL3VTWYdOBb625/sf6N7VAoQxoBqOSBShl0sh0sm1qxRuEvxBqMJVZN9M5B
	 EvZDL20R1tiALVeFOG5Z98u/BVQUBxJCEIk0fHirhc3I+H/IFI67/x2qOKlDNV0D3w9zi
	 ImZJ8YmiZiKdZQnhcXfIO1QoqOlU0HZCYTQKANNBnNALzi7nuIRHUzfjPLf+3nLKCJ7P+
	 dierafDcclYiE9Z1Zpw1aSWumPMJoh4vgaWnFQDSDfxG2LPxwhmTmLRuothURPZzJqFII
	 pd3as/yZfoaQPRCrA8leThaMd9ibiwhJgdYLRDZROVG9TVgVT6io+HkgoZy3TxUvJDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a0Y8YN2m0EGentE+5SzLWTzzXJph/cI8OQRoAsSXn/g=;
	b=qvvaNqQZXpvJZsB95KOC6OzKnCL1/yK3q9CTXcy4r+Gvclnxboa0bYL0pWOKTyNNuiwf
	 c4umSS4d5qs1Vra3KhFJ1/IUsb2uy4JS4Phd6HudqOienKWtqwKQfuSEUIIbIKBcB1Ro2
	 AdxIWNWscbF6NgfFoT5UZI/gC48qQc5LHPvHsTVTAr9eGGMuWykMT0QRYgectfwyTLxiN
	 FNrDSrXIRE4Od+32tIInS04TttFIDgfdE+L7GMgLbNMoZ48MclZCaUc386yxZOtO0B/5D
	 GFcMWzvxfVSGesY9ZULQoL5dgRfFsnnSxRJhJAoqaM80ue/aM2eIfJcVVIQggqoWCPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jdBmtu+7;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2533860A2609
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2533860A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jdBmtu+7
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so939922c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:01:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797969714; x=1798574514; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a0Y8YN2m0EGentE+5SzLWTzzXJph/cI8OQRoAsSXn/g=;
        b=jdBmtu+7vOZ2XDpw5WGJkVjqvTnYrTpx9Cq/R74y8mZz4Pc2grKi9Jrmz5j6Za2B+q
         uLRnut/kgHa2JJRvibbZFLMJuRkFfEOLfw7w7R41cNGWSny8kSZPNEMymWbGrE078AG6
         MYyTP4ZdUo9LxGbb1oQSZAXXb7d0JCUcthi2qOqJderRPaOqLjCtFHNUMZ2VG2s6If+D
         TtPd3pF5Cm9ABUVVKHVHXIbWqGlaq/7x4hcZK+kk9rMweNQky/ct5aQAkUmqn2MhiLQ+
         5ZB+ds66/VxyGwZb1jswhaIbG2FoKe2AU3iOxxPUNGf24tsNYSHI5rIFGjnOpjK01iQy
         LnXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969714; x=1798574514;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a0Y8YN2m0EGentE+5SzLWTzzXJph/cI8OQRoAsSXn/g=;
        b=2TEs76rdK0ne8bXGak/cI9SotqGFqGWWnSmUMV5sfP5UUzJ66h4pbnG8si5bWEaaQQ
         GkQ2juPxszQNrRvjtetcL8BFRQhC84PssT5nX3Yk5zMNc9PE3hU5Q8FFtLiA6KNZU8Iy
         6jzq5lag+yY0LzKFdC51/SXxHfO9Md2HnKcyQrV1WCHHdpydKMy0OLJ+apUABmvp/Poi
         1FFAVsQN3qaKgrGNir1ABUmTkkLpytTasxridQPooXJd1dWO4cwsXHl8Ftvob2JDbQe8
         uqInH4tb5Dz+IbeiO57iOZRnSmlYj3StYZC6dKOVPHoXBoeIWvOQSJG24z/B/+bms3X9
         cVuw==
X-Forwarded-Encrypted: i=1; AL+hErEI03Qei1YanAUYURb6nI8H7B+oNSFTK1DT47wJU6/t/95a6qkjb0OKeiKJ5yIiRZ/WjL1BjNIrw/Zh6UQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3nej/+4c554X9q762tQ114QVmiD3N7VcrX/PsM9RscZFP55gp
	aRtUySCA9kohoDn9CM+ayFeZv+jbGXdmdT2iU/1Vnu5BACTUPzB5o9q7
X-Gm-Gg: AZFdTZcDtaLI8cQzslL9LPO2nCi3c/wCnPwpMVEv/Q5xwvLpbAIVMINZjMZuwUYRJjz
	zKZk9cGF5TE9pGEfM+mRKySl7V+dqZIIhsoVDp8N7lTBIyYGG2YH46JJfkEYLSW/8QIvsEZzGaf
	4Fnjjy2fzaJhBbn705JEH/uvv+wok7pYoeVA0z2qiOWCoYtIJ077yJmP/BaY4HF376+BtMLTUmi
	RnaPNggtnwmExRVLSiopSC6aRBYVS3XEFwhGhX4yDxH6nTJh6OBW7r8iYDvo+V15ChloREKEN53
	wDzooqURP+KDIidsUqyX+G8YHR66lXGOjD7gQy5Yi4qbLIYHSpgbWqOy9WO2txYCFGvTJO7VvPP
	nyzauKUix4/JJS0jyQoqp9ZfV5OP4UwpxJcq2u2r60ksMXNgOwoXYFlI2i6XgLWnP1VitKFeRQZ
	+gj/fV5mwKOJ73Ti9aZZmkaUX09Otkfo89YE/zJNQ1QYuk1JNfdTMfgpNYx2r7tCAQeL9e82cT6
	/GQhgXdb1zMxoTZAsK2VFjbXRgfO/qEg5GtaV0CHsQz+VlmpaDrg12OtHRc/9WySsIjhFI6uCNL
	s6jOPgY9hGPZFEO92z69I+4wT9xZyH4AfEJIr1EFKjXRd4y2Mo3rsQozSRGTCkyQdWuA8qdyHUC
	n6o2JrRLTTqnI/ptkXOxG44qfHjKMxT3JwkthEfLIArDb4707HXNfgYWW0IX1xUpsv9E=
X-Received: by 2002:a05:701a:699f:10b0:1b5:f642:c9ac with SMTP id a92af1059eb24-1c9b8b31eb3mr2817685c88.19.1797969714227;
        Tue, 22 Dec 2026 12:01:54 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:97b3:7a8a:5d8f:b72a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm25428100c88.2.2026.12.22.12.01.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:01:53 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Neal Cardwell <ncardwell@google.com>,
	Matt Mathis <matt.mathis@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Ondrej Mosnacek <omosnacek@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	selinux@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dave.seddon.ca@gmail.com
Subject: [RFC PATCH net-next 5/6] net: add a host sysctl for host-wide socket diagnostics
Date: Tue, 22 Dec 2026 12:01:46 -0800
Message-ID: <20261222200147.131735-6-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261222200147.131735-1-dave.seddon.ca@gmail.com>
References: <20261222200147.131735-1-dave.seddon.ca@gmail.com>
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

Default host-wide TCP dumps to off. Check the host switch once at
admission after the credential check. Disabling it blocks new requests
and allows an admitted reader to finish. A kernel without CONFIG_SYSCTL
keeps the switch off.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 Documentation/admin-guide/sysctl/net.rst | 14 ++++++++++++++
 include/linux/sock_diag.h                |  2 ++
 net/core/sock_diag.c                     |  7 +++++++
 net/core/sysctl_net_core.c               | 10 ++++++++++
 4 files changed, 33 insertions(+)

diff --git a/Documentation/admin-guide/sysctl/net.rst b/Documentation/admin-guide/sysctl/net.rst
index fe43e8595958..24156feb0984 100644
--- a/Documentation/admin-guide/sysctl/net.rst
+++ b/Documentation/admin-guide/sysctl/net.rst
@@ -46,6 +46,20 @@ Table : Subdirectories in /proc/sys/net
 1. /proc/sys/net/core - Network core options
 ============================================
 
+sock_diag_all_netns
+-------------------
+
+Allow host-wide TCP socket dumps with SOCK_DIAG_BY_FAMILY_ALL_NETNS.
+The switch exists only in the initial network namespace. A request also
+needs a NETLINK_SOCK_DIAG socket in that namespace and CAP_NET_ADMIN in the
+initial user namespace, so enabling the switch grants nothing to a
+container's network administrator. Ordinary per-namespace dumps are not
+affected.
+
+The switch is checked when a dump starts; a dump already running completes.
+
+Default: 0 (disabled)
+
 bpf_jit_enable
 --------------
 
diff --git a/include/linux/sock_diag.h b/include/linux/sock_diag.h
index fcb6f43417bb..599057eda548 100644
--- a/include/linux/sock_diag.h
+++ b/include/linux/sock_diag.h
@@ -22,6 +22,8 @@ struct sock_diag_handler {
 	int (*destroy)(struct sk_buff *skb, struct nlmsghdr *nlh);
 };
 
+extern u8 sysctl_sock_diag_all_netns;
+
 int sock_diag_register(const struct sock_diag_handler *h);
 void sock_diag_unregister(const struct sock_diag_handler *h);
 
diff --git a/net/core/sock_diag.c b/net/core/sock_diag.c
index 3ab0266daf11..a23ada99f9e7 100644
--- a/net/core/sock_diag.c
+++ b/net/core/sock_diag.c
@@ -21,6 +21,8 @@ static const struct sock_diag_inet_compat __rcu *inet_rcv_compat;
 
 static struct workqueue_struct *broadcast_wq;
 
+u8 sysctl_sock_diag_all_netns __read_mostly;
+
 DEFINE_COOKIE(sock_cookie);
 
 u64 __sock_gen_cookie(struct sock *sk)
@@ -271,6 +273,11 @@ static int sock_diag_all_netns_check(struct sk_buff *skb,
 		return -EPERM;
 	}
 
+	if (!READ_ONCE(sysctl_sock_diag_all_netns)) {
+		NL_SET_ERR_MSG(extack, "Disabled by net.core.sock_diag_all_netns");
+		return -EACCES;
+	}
+
 	if (nlmsg_len(nlh) < sizeof(*req))
 		return -EINVAL;
 
diff --git a/net/core/sysctl_net_core.c b/net/core/sysctl_net_core.c
index 375af3bc208a..ead86fb273ec 100644
--- a/net/core/sysctl_net_core.c
+++ b/net/core/sysctl_net_core.c
@@ -11,6 +11,7 @@
 #include <linux/sysctl.h>
 #include <linux/module.h>
 #include <linux/socket.h>
+#include <linux/sock_diag.h>
 #include <linux/netdevice.h>
 #include <linux/ratelimit.h>
 #include <linux/vmalloc.h>
@@ -436,6 +437,15 @@ proc_dolongvec_minmax_bpf_restricted(const struct ctl_table *table, int write,
 #endif
 
 static struct ctl_table net_core_table[] = {
+	{
+		.procname	= "sock_diag_all_netns",
+		.data		= &sysctl_sock_diag_all_netns,
+		.maxlen		= sizeof(sysctl_sock_diag_all_netns),
+		.mode		= 0644,
+		.proc_handler	= proc_dou8vec_minmax,
+		.extra1		= SYSCTL_ZERO,
+		.extra2		= SYSCTL_ONE,
+	},
 	{
 		.procname	= "mem_pcpu_rsv",
 		.data		= &net_hotdata.sysctl_mem_pcpu_rsv,

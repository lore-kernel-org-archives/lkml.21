Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538477;
	b=rJYGHihEBsmlj4lYFr6xFiPa2dhtWKZSKtwyF2LdEsmoSJcdArVPfAElzNxDHCM+98m3
	 e7+nE+8ZGZLOG0spnfYhhUXF8MBz80WBmc+hcOyRalmKTAj+/uZ7yHvvl2B2zmXzs2cNB
	 PJbuW2yH12atkLzIEYT0qDZZn7Okr0rVR9kGkafC7/KKNRWWdnXokYvdipiUiVXP++Mmz
	 C1ZH2YYbW+9KBr9h64LtAVB1dZoHyv2YplhUfSGVX00pzXMI1ZJhcYIoE8f2QbY1ewQwA
	 IeHVlm/lijpCntbDI3rgzpPq7RP4Q+alm0Znpw8PPq91Ag0Uf6LMxBMsWIpx/3o1h3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=iGYnLrU74IqXcFFuzCQo6NN46ahC1uYKJ8mQuKL9f4M=;
	b=qJosfHMk1gzTIZThQPuTZvZoSEzQaWHu340iDwYfQ9nJwdT4n6FPw3P2GJXiiMVNWljv
	 eeEWMQHUOHj50yYi5zftpQiuW8pC1l9OZddbloKm/ELgUuVL/1gM7FdGpOYdXR/bg5aIa
	 8J5D0tqSLsvBT+yWZng9purhn0C6ABaS76naOfIa2m6LZlG9lGCuq91ItZcGKQPq4XllS
	 hGJwk8/y9fCFQYjGQb9JNN60iMNX735K70uKXRTx58XPLcOfVDSvY6D5oFyLTrVN/8N/v
	 /CS/PsM6Ew/DuD/9dCi7QxmPX5RjMnA17Zt4RAejb2BUykn2EM+u/chk/Y1gnvTNe6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TcQ1Rcb2;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FDA4606A332
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FDA4606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TcQ1Rcb2
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so7490925e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:14:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797538475; x=1798143275; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iGYnLrU74IqXcFFuzCQo6NN46ahC1uYKJ8mQuKL9f4M=;
        b=TcQ1Rcb2WvNyODmeUPyHgKEv/Y5GXGpAj/qdOa656ByTG2cQOzHlwk+TzvOIRGpn+O
         VkE7HKkcQ1HxJISOFdnBcf/12x2qgrIbSZ/6GOIJ+pPmSGs/oPyi7lzJ4ybc18+28RHA
         MrTMmQum3mSMvS1VnuurrdWjSwsT14pJUk2xQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797538475; x=1798143275;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iGYnLrU74IqXcFFuzCQo6NN46ahC1uYKJ8mQuKL9f4M=;
        b=Gzeo4//IQ0eOtME4wjGVcXyNmrZonrEyM2lHBMHqftqPUiJRhkpE5gXeozDq/qkuRH
         Jfyhkdyc63cEg9XJ9QC3DSCQsgihCGs56rJBpy69HmUj8TT+lTCrcnDV/b4BxpZ+b34o
         nfFdZxGsRcHxOvUo+xveydPDp/HRjfNPmdAEPkO9qX+n2V+eksvA8FWb5EGax+z10+cm
         hf1VMSFcAcbHp+qKh2e7djrRS5io2xogCKE8rBl0aOqzfcSOcPQLDlryEL53pFtytnIy
         d0XIyu+7obsp6OtUNbxw3hDq5pF15di9p9JU9t9acfW1At/vWtG3bl85ASxdGJHD12Yy
         FC6A==
X-Forwarded-Encrypted: i=1; AL+hErExKDyDxB7zCSHfrVq9VIOdA1Sjiz4JVpeOu8F8nOxs+JeHCPcncYPwRxRJO2vbbjgvI9MduSehUPF6QbY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1ARgAfkofTqAxgxy5WMZR1J0YfvZ6g+XgncP61Knt7Vvq35MW
	QXvAL56SU9pAeVnmYFieVP8mDz2OTeofZOmfL7IG83RiyzZAXq4OMNPKEQnxYlDfLzc=
X-Gm-Gg: AZFdTZdi9kPaMR6IZcEVNbidtDn2qWSTf0B1ZPM2T6YbXkwfG8hYl/3CjoyA9lD8WwK
	0U176peRlY63AP8EAW1x/faunWTuWJo6erNHp596PxfNWNTrz/DC73l9LtSQd1x79Y0DiO4wz1R
	xRWyxF6MFlm6AxPNwz01fgJwRTdFK6b22BNX1cqD2LpfFI1GQt0tsR10FwXJ0zUulblBU47aeGc
	FIF/MUmjem7a5Zbv7yyGR+dS6dai0cNjdS+VozF59PjncbS952IM+8BEDvEzmT5qPmVK7n13Cl8
	ouEnTFKicbYGblwkEliA58SGBPF/jRQO4Rit6cT9CYbuehlWeqV/1qt+pvxnA5b18fX6lPhx6Dk
	/wMJsLKpROBmPsD+TTAyfb4MMNmY00YGG/VDDcWh5vv/WcTmf2u+K6xZMLU2zdNVL6oyMor0NmH
	kWmJT2bPQPYfCjQbQR7LPzNJLHT+A4DnsIuPaiuq1Onp4tHKLYlbRIXpiGtOSty13gJ/y/qxh5L
	nbsv4GrNnhGuuNR+C9wxEYrrjNRuVPiemx32fOZ/Y7ebjyx53GDF8X8cL434VKA2UIHFHU5ZYBq
	oEIJolQVrD3jBtPBg4qYVEgJ6hXZvQP131HN9l8JHWmqtQEjSK4SSrGo7WY7SPiM/GFmo7Gs491
	Vkcs++SRANrqCSGOs0DzE4jOXlTyITo92nI+dhWnj8CWYSnFnTs/SXexzj0uyy6KWZbzMzXosQr
	H4KkhtCAjDi/pElhFTP+id8CuCZhkZnNGTbJ46lyMl5W8cvX4ZMs/tDviRsqEWWB+R0KFslHdwO
	j7XXwNLQflaT97YFrXB3ftYlXZmaWQfKLGWaCXdLP+zjiWpDIofooKVbCv8pTMI4jUJ/nY=
X-Received: by 2002:a05:600c:350f:b0:4bd:971e:bdff with SMTP id 5b1f17b1804b1-4bd9e0dbe8amr55438345e9.20.1797538474743;
        Thu, 17 Dec 2026 12:14:34 -0800 (PST)
Received: from localhost (host-79-32-238-46.retail.telecomitalia.it. [79.32.238.46])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm225230385e9.0.2026.12.17.12.14.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:14:34 -0800 (PST)
Date: Thu, 17 Dec 2026 20:14:32 +0000
Message-ID: <80a1d42412778066627ab80928e6d89fe3f51321.1797538398.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH net-next] netconsole: enable context analysis
To: Breno Leitao <leitao@debian.org>,
    Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>
Cc: Gustavo Luiz Duarte <gustavold@gmail.com>,
    netdev@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Andy Shevchenko <andriy.shevchenko@intel.com>,
    kernel-team@meta.com
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Andy asked in review whether __must_hold() would let the compiler catch
locking mistakes in netconsole [0]. It only does that in files built
with Clang's context analysis, so let's enable it for netconsole.

With Clang 23 netconsole.o builds without warnings at W=1, with and
without CONFIG_NETCONSOLE_DYNAMIC.

Link: https://lore.kernel.org/r/axMmKtBfzEW00KSR@ashevche-desk.local [0]
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/net/Makefile     |  2 ++
 drivers/net/netconsole.c | 43 +++++++++++++++++++++++-----------------
 2 files changed, 27 insertions(+), 18 deletions(-)

diff --git a/drivers/net/Makefile b/drivers/net/Makefile
index 18db7d4c9aab..69e48dd37c16 100644
--- a/drivers/net/Makefile
+++ b/drivers/net/Makefile
@@ -3,6 +3,8 @@
 # Makefile for the Linux network device drivers.
 #
 
+CONTEXT_ANALYSIS_netconsole.o := y
+
 #
 # Networking Core Drivers
 #
diff --git a/drivers/net/netconsole.c b/drivers/net/netconsole.c
index 4b546194f717..1bbcd19e0e38 100644
--- a/drivers/net/netconsole.c
+++ b/drivers/net/netconsole.c
@@ -109,18 +109,19 @@ static bool netconsole_kernel_dying(void)
 	return oops_in_progress || test_taint(TAINT_DIE);
 }
 
+static DEFINE_SPINLOCK(target_list_lock);
+static DEFINE_MUTEX(target_cleanup_list_lock);
+
 /* Linked list of all configured targets */
-static LIST_HEAD(target_list);
+static struct list_head target_list __guarded_by(&target_list_lock) =
+	LIST_HEAD_INIT(target_list);
 /* target_cleanup_list is used to track targets that need to be cleaned outside
  * of target_list_lock. It should be cleaned in the same function it is
  * populated.
  */
-static LIST_HEAD(target_cleanup_list);
-
-/* This needs to be a spinlock because write_msg() cannot sleep */
-static DEFINE_SPINLOCK(target_list_lock);
-/* This needs to be a mutex because netpoll_cleanup might sleep */
-static DEFINE_MUTEX(target_cleanup_list_lock);
+static struct list_head target_cleanup_list
+	__guarded_by(&target_cleanup_list_lock) =
+	LIST_HEAD_INIT(target_cleanup_list);
 
 static struct workqueue_struct *netconsole_wq;
 
@@ -291,11 +292,13 @@ static void netconsole_target_put(struct netconsole_target *nt)
 }
 
 static void dynamic_netconsole_mutex_lock(void)
+	__acquires(&dynamic_netconsole_mutex)
 {
 	mutex_lock(&dynamic_netconsole_mutex);
 }
 
 static void dynamic_netconsole_mutex_unlock(void)
+	__releases(&dynamic_netconsole_mutex)
 {
 	mutex_unlock(&dynamic_netconsole_mutex);
 }
@@ -1474,6 +1477,7 @@ static int calc_userdata_len(struct netconsole_target *nt)
 }
 
 static int update_userdata(struct netconsole_target *nt)
+	__must_hold(&dynamic_netconsole_mutex)
 {
 	struct netcons_userdata *new = NULL;
 	struct netcons_userdata *old;
@@ -2798,6 +2802,17 @@ static void free_param_target(struct netconsole_target *nt)
 	kfree(nt);
 }
 
+static void free_param_targets(void)
+	__context_unsafe(/* callers ensure nothing else can reach target_list */)
+{
+	struct netconsole_target *nt, *tmp;
+
+	list_for_each_entry_safe(nt, tmp, &target_list, list) {
+		list_del(&nt->list);
+		free_param_target(nt);
+	}
+}
+
 /* Register the console of an enabled @nt, @flags can request CON_PRINTBUFFER.
  * If that fails, disable @nt, as it would not print anything.
  */
@@ -2849,7 +2864,7 @@ static void netconsole_unregister_console(struct netconsole_target *nt)
 static int __init init_netconsole(void)
 {
 	int err;
-	struct netconsole_target *nt, *tmp;
+	struct netconsole_target *nt;
 	unsigned int count = 0;
 	unsigned long flags;
 	char *target_config;
@@ -2905,10 +2920,7 @@ fail:
 	 * from the boot/module option exist here). Skipping the list
 	 * lock is safe here, and netpoll_cleanup() will sleep.
 	 */
-	list_for_each_entry_safe(nt, tmp, &target_list, list) {
-		list_del(&nt->list);
-		free_param_target(nt);
-	}
+	free_param_targets();
 
 	if (netconsole_wq)
 		destroy_workqueue(netconsole_wq);
@@ -2918,8 +2930,6 @@ fail:
 
 static void __exit cleanup_netconsole(void)
 {
-	struct netconsole_target *nt, *tmp;
-
 	dynamic_netconsole_exit();
 	unregister_netdevice_notifier(&netconsole_netdev_notifier);
 	flush_workqueue(netconsole_wq);
@@ -2932,10 +2942,7 @@ static void __exit cleanup_netconsole(void)
 	 * destroy them. Skipping the list lock is safe here, and
 	 * netpoll_cleanup() will sleep.
 	 */
-	list_for_each_entry_safe(nt, tmp, &target_list, list) {
-		list_del(&nt->list);
-		free_param_target(nt);
-	}
+	free_param_targets();
 
 	destroy_workqueue(netconsole_wq);
 }

base-commit: e88a6476165f448f65b13e6a849fe1ff71779c40
-- 
2.56.1


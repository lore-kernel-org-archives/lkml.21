Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798850399;
	b=suC0Fe35JhNfSP3NekV0OX0W+p48yPKHAOEClzCiChrvbWE6rYJiqXDQJm3bFziGiOA7
	 /Hy7rp+62zD1GvDFJn+gT9jcVgWi/eIy4FaC08fKIBN5nWaVHw/AUxl1RnjThQlSrfVw7
	 3aiwT0EWGNrs4yazpU9t1Jc0bP4ih8YtyoYc0AwbE1ghavRWAjUK8uRi0gZK3Pmv2vBBK
	 s60HHhgrWn9Z2WCtf1A5jVXVBgscGMgW5Srl8yeqRD8y05HWQ2Gnj9tL7XcCpg1PBUwRT
	 /We1qF4u2yz3zGpkSZX2aQ3Jp6bMPdJqH9/PwZgyK5Gr13GlT28/yN7t+bejK9XCVyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798850399;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7wAvLgQWOQBvHapee/UDUYWuSo1z9dFvRlyKPJWrHjs=;
	b=n5Xr/bk6fmCNUpUPcednxpRcMMt7/AOmza3+dxudifaxOWMXfWoaaYG24MbP/DU8CIdh
	 H/G6yYGP5BtckeHDaWmQY/vHvFbjNBVYMRgFIS/A8TojIYRkQcBgeMn7oaIq9kyStBASu
	 SwKanqk0JHrFazSZ8Xqhi3QQeUcadAYibLfRA+MyyO1S4NuL8zIKpWitglDWUlpc30JK8
	 HuXfl8MMAoeyzDQqt24YeABvjpn0Res17KlMQoPIL/givlgpl3ztHl1eHUXgr2umxxmEu
	 Dzr4F6YMHT6i6xOtirfU4XMjfSM/mE3EI6sl8bqNDy/yGImImHGvVk3ead49M84LVBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=offbydefault.org;
	spf=pass smtp.mailfrom=offbydefault.org;
	dkim=pass header.d=offbydefault.org header.i=@offbydefault.org header.a=rsa-sha256 header.s=fm3 header.b="OnQgsK/a";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jmCp59YI;
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F97606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 00:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4F97606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=offbydefault.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=offbydefault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=offbydefault.org header.i=@offbydefault.org header.a=rsa-sha256 header.s=fm3 header.b=OnQgsK/a;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jmCp59YI
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id A04FA14001DB
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 19:39:57 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Fri, 01 Jan 2027 19:39:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	offbydefault.org; h=cc:cc:content-transfer-encoding:content-type
	:date:date:from:from:in-reply-to:message-id:mime-version
	:reply-to:subject:subject:to:to; s=fm3; t=1798850397; x=
	1798936797; bh=7wAvLgQWOQBvHapee/UDUYWuSo1z9dFvRlyKPJWrHjs=; b=O
	nQgsK/aWRCNjQf8AhrLCg4yBEs/VyXCMFDHi1qmu/EN4F9I7790meZAhvpe32qdL
	wX8nJw5KJLiOfMqjgrs93JKNSUyIJWV9nyxyMM+6I+gFCl28RIrvWWX0lgkwlCF8
	/N7Kn2V2VWn09doMJqLnkN/zOAN77UPQvPEiYX8nAluIazII8sZAaGo57eZA2Z7k
	fAmx20Slbk8vAmv/QMO/Zl4gJoXTJWvSJMb/QWS2b8Mk5oqxMqWjuT798vzJ/+cq
	jKtK0Qq2cJbc8yJ8sTRIEWDSDcewiXDy2/l9GVkEqTqE5Rt6RDDuc2X8B7kyYyg8
	CrDX0cuq0tFCvmCis8QLw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798850397; x=1798936797; bh=7wAvLgQWOQBvHapee/UDUYWuSo1z9dFvRly
	KPJWrHjs=; b=jmCp59YI6JUwmMriflykO00Y0e/wUgepkc2OlADFoIomgaUrAyP
	OZY4kaErJ8skQvKnRW1i/2QcsC1/ngNBnzmiKVj70R7TS84BfMIVPrOd3yNh5qer
	joyBaZvH7RDyWqd57VsDI/N026U0aEFr2lk26DD7038SaaPWw5zdIzSX/Ou3xTh4
	ZrQyx4cPAUrX6Dyk1qA7Uc2qaI1idOzhosvuMEJn0UV2q+ETYVbZZ124NO4hMcoc
	sgb9yuzufHeE9Mz681Jg8WOu7JDZvWTwzXunSTNK8grDGRrSsJIN6WpzYH/T4GjA
	vjGP3XFmU38czTEhQdOdMtIMh9iEoRmocHg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=offbydefault.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798850397; d=offbydefault.org;
	mf=PHBhdWxAb2ZmYnlkZWZhdWx0Lm9yZz4=;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:h4lY4a/DtjtJ7L+yE+niGnwSqrz9GUJY1tXAMA/jlAK9dMb
	sXXesQNO9iuZb8HWuqDDEhvbp62sn8DdxHmXqq+/7YKDabl81w6uv72E0If3o4qR
	SwNG8ntd0b0jjc/kYGVYPV9Q5x2M792sPwPgc5O8IMTaK4r5sCrmWRO9vqalS6pK
	uHWceq8fkAe4dPdEyoX3yE7lMIK34XaTPv9MTpm/Vcjqb9EltAOiWO7CUWPNRVtM
	9WpMeGtevN3/jQ1w3CZn/zf8TxwsS8qJPK0GmCZvRFdSOuIak5z54LhKCNA35iil
	g4nKEU3/T+S1qr7Ef0MytPuOHjP4ZWVaOQBLlzg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:Eztp967HhacKgOkNnXTTsiZ8ZQnUf4oJ0WPSiLB2X6E=:tnJCAfXcKRZY1tZQuaDBIFDj7YeO9NH76crLwiW1vmM=;
X-ME-Sender: <xms:XUc4a26lAXMkf7wYjvPE1SjEOhuEeGY6peJFwAfNC99OI2IYYH2zoPg>
    <xme:XUc4a5OzqTsww1DYJyKWpHdiWAVfgyAjs3Mu97A-IHvodkjZZQWb9PpWse9VsFfRO
    d3joV_fJyLbR6W13kSbRt0tj0EGeGc0vQE3TQwqq54I9wJj8HyA1OQ>
X-ME-Received: <xmr:XUc4a8tWkUrufmsmR2E-w-5NcjzSVUkmwbVmFRjEwZjjhG4k2FO5w110GiM1I4Vzzljo>
X-ME-Proxy-Cause: dmFkZTGdYJfTNfHNiFj1EJnYGC+AGZfkMStGjJWAfCPiMb8FQITbh2w34uAfx5b9KMMbzc
    fqYkO9ACDghPHrbxvhUNmwNRY60Vur+BxTJixv/sS0giOh7cG4/MJb0qMedbimE2YqqTm5
    cNCjOUOMZJ8gNTkwD8T8DebQKyemfgdLi9mVTIoFs7CfV/5KR3d6Htz7BTtp2qziOeiYd9
    kDIXjg75bnI5fGSmMAXbULK0QLh7DTqTaxRm9xB+BUFtLO4Yj6T99KPRpDkiu28KKRyHIM
    hDxg6alByEl4DrbvCHgNb6wdXjEUlOYk4dx34P4GR/8S0iJV41CMMgax0qbdjAgHFQVEk1
    nFqhdLG62mf6ZvJ/q36c1yWk8sfFHhoeBbo0aHt4+L7wMYoyGZ4W0DD5WDs9efEtw2GRK7
    vbC5DjX7I+WisfyZLB13++3b6w3RKnTt+dL1k3gggTJhZR0zYh0eixGXmPhgMesr9wfMyE
    kkEY8ZipTihv9lIVYELWNZr2yvC3Ej+9O2Dz8UQ7eY4Aa+Ea6jmpSEW75yVO9Z/+AwDCMb
    lLoETZx9HdWjsWBDcVpFjza9KQgZ8+XMoJ1o4i5gZ4YVgWnNos7/l6FKF2FqpQjHLynk57
    X6GXVH3IFRiM7n3FgV3dsM7NFY3YnM9BJXBsdHnF3/17xjyrDcixzVdAkgfQ
X-ME-Proxy: <xmx:XUc4a0Z1MPC5YLHxz2EGjjEPIsNLYyIzrFoAe6dYnoBJkVOkvDedTA>
    <xmx:XUc4a2xJj6xjJ12cDSbg8TNoEzxTnDSuL7tUoveK21EPfIYHRfL8_Q>
    <xmx:XUc4a0hPV4uH7QOUihCiZ0Bt75Cm370itp-X7NCT-sil2Hp8Ujsipw>
    <xmx:XUc4a6lNCzfqPv0iLDjTLPgVGVxt2rF5PE1BJ-fy8JDDx2DlCtjdqQ>
    <xmx:XUc4a9K69sxOgR8jvjrP_KM6dDaIQbn_znMhIBjLVFJ0qhE5uwN-FCnf>
Feedback-ID: ibdbe4ae6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 1 Jan 2027 19:39:56 -0500 (EST)
From: Paul Ammann <paul@offbydefault.org>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	coreteam@netfilter.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH nf-next] netfilter: conntrack: add KUnit tests for TCP sequence adjustment
Date: Fri,  1 Jan 2027 19:39:55 -0500
Message-ID: <20270102003955.25036-1-paul@offbydefault.org>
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

A length change recorded at a TCP sequence number affects offsets
strictly after that position. Counting the same change again on a
retransmission would shift subsequent sequence numbers twice.

Check offsets on both sides of the correction position and at the
position itself. Cover repeated and older updates, signed changes,
sequence number wraparound and independent adjustments per direction.

Exercise reset with two nonzero offsets and verify that the first
change on a reused connection can precede the old correction position.

Signed-off-by: Paul Ammann <paul@offbydefault.org>
---
All seven tests passed on arm64 under QEMU in each configuration:

  CONFIG_NF_CONNTRACK=y  CONFIG_NF_CONNTRACK_SEQADJ_KUNIT_TEST=y
  CONFIG_NF_CONNTRACK=y  CONFIG_NF_CONNTRACK_SEQADJ_KUNIT_TEST=m
  CONFIG_NF_CONNTRACK=m  CONFIG_NF_CONNTRACK_SEQADJ_KUNIT_TEST=m

With CONFIG_NF_CONNTRACK=m and IPv6 disabled, I loaded nf_defrag_ipv4
and nf_conntrack first. Loading nf_conntrack_seqadj_kunit then ran
all seven tests with no failures or skips.

I ran the full x86-64 UML KUnit configuration with CONFIG_NETFILTER=y
and CONFIG_NF_CONNTRACK=y on both trees. The baseline had 9,906 passes
and 55 skips. With this patch, 9,913 passed and 55 skipped. All 237
existing suites had identical results.

 net/netfilter/Kconfig                         |  11 ++
 net/netfilter/Makefile                        |   1 +
 .../tests/nf_conntrack_seqadj_kunit.c         | 150 ++++++++++++++++++
 3 files changed, 162 insertions(+)
 create mode 100644 net/netfilter/tests/nf_conntrack_seqadj_kunit.c

diff --git a/net/netfilter/Kconfig b/net/netfilter/Kconfig
index 09874c26fd13..fe165f246036 100644
--- a/net/netfilter/Kconfig
+++ b/net/netfilter/Kconfig
@@ -108,6 +108,17 @@ config NF_LOG_SYSLOG
 	  by means of per-address-family sysctl tunables.
 
 if NF_CONNTRACK
+config NF_CONNTRACK_SEQADJ_KUNIT_TEST
+	tristate "KUnit tests for conntrack TCP sequence adjustment" if !KUNIT_ALL_TESTS
+	depends on KUNIT
+	default KUNIT_ALL_TESTS
+	help
+	  Test TCP sequence offsets across payload length changes,
+	  retransmissions, sequence number wraparound and connection
+	  reuse. These tests require no network traffic.
+
+	  If unsure, say N.
+
 config NETFILTER_CONNCOUNT
 	tristate
 
diff --git a/net/netfilter/Makefile b/net/netfilter/Makefile
index 6bf74d488a29..aa82c2f2a656 100644
--- a/net/netfilter/Makefile
+++ b/net/netfilter/Makefile
@@ -32,6 +32,7 @@ obj-$(CONFIG_NETFILTER_NETLINK_HOOK) += nfnetlink_hook.o
 
 # connection tracking
 obj-$(CONFIG_NF_CONNTRACK) += nf_conntrack.o
+obj-$(CONFIG_NF_CONNTRACK_SEQADJ_KUNIT_TEST) += tests/nf_conntrack_seqadj_kunit.o
 
 # netlink interface for nf_conntrack
 obj-$(CONFIG_NF_CT_NETLINK) += nf_conntrack_netlink.o
diff --git a/net/netfilter/tests/nf_conntrack_seqadj_kunit.c b/net/netfilter/tests/nf_conntrack_seqadj_kunit.c
new file mode 100644
index 000000000000..00a01ebeef89
--- /dev/null
+++ b/net/netfilter/tests/nf_conntrack_seqadj_kunit.c
@@ -0,0 +1,150 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* KUnit tests for conntrack TCP sequence adjustment. */
+
+#include <kunit/test.h>
+#include <linux/in.h>
+#include <linux/module.h>
+#include <linux/slab.h>
+#include <linux/spinlock.h>
+#include <net/netfilter/nf_conntrack_seqadj.h>
+
+KUNIT_DEFINE_ACTION_WRAPPER(seqadj_free_ext, kfree, void *);
+
+static int seqadj_test_init(struct kunit *test)
+{
+	struct nf_conn *ct;
+
+	ct = kunit_kzalloc(test, sizeof(*ct), GFP_KERNEL);
+	if (!ct)
+		return -ENOMEM;
+
+	spin_lock_init(&ct->lock);
+	ct->tuplehash[IP_CT_DIR_ORIGINAL].tuple.dst.protonum = IPPROTO_TCP;
+	if (!nfct_seqadj_ext_add(ct))
+		return -ENOMEM;
+
+	test->priv = ct;
+	return kunit_add_action_or_reset(test, seqadj_free_ext, ct->ext);
+}
+
+static void seqadj_correction_boundary(struct kunit *test)
+{
+	struct nf_conn *ct = test->priv;
+
+	nf_ct_seqadj_set(ct, IP_CT_ESTABLISHED, htonl(900), 0);
+	KUNIT_EXPECT_FALSE(test, test_bit(IPS_SEQ_ADJUST_BIT, &ct->status));
+
+	nf_ct_seqadj_set(ct, IP_CT_ESTABLISHED, htonl(1000), 8);
+	nf_ct_seqadj_set(ct, IP_CT_ESTABLISHED, htonl(1100), 0);
+
+	KUNIT_EXPECT_TRUE(test, test_bit(IPS_SEQ_ADJUST_BIT, &ct->status));
+	KUNIT_EXPECT_EQ(test, nf_ct_seq_offset(ct, IP_CT_DIR_ORIGINAL, 999), 0);
+	KUNIT_EXPECT_EQ(test, nf_ct_seq_offset(ct, IP_CT_DIR_ORIGINAL, 1000), 0);
+	KUNIT_EXPECT_EQ(test, nf_ct_seq_offset(ct, IP_CT_DIR_ORIGINAL, 1001), 8);
+}
+
+static void seqadj_retransmission(struct kunit *test)
+{
+	struct nf_conn *ct = test->priv;
+
+	nf_ct_seqadj_set(ct, IP_CT_ESTABLISHED, htonl(1000), 8);
+	nf_ct_seqadj_set(ct, IP_CT_ESTABLISHED, htonl(1000), 8);
+
+	KUNIT_EXPECT_EQ(test, nf_ct_seq_offset(ct, IP_CT_DIR_ORIGINAL, 1000), 0);
+	KUNIT_EXPECT_EQ(test, nf_ct_seq_offset(ct, IP_CT_DIR_ORIGINAL, 1001), 8);
+}
+
+static void seqadj_out_of_order(struct kunit *test)
+{
+	struct nf_conn *ct = test->priv;
+
+	nf_ct_seqadj_set(ct, IP_CT_ESTABLISHED, htonl(1000), 8);
+	nf_ct_seqadj_set(ct, IP_CT_ESTABLISHED, htonl(900), 3);
+
+	KUNIT_EXPECT_EQ(test, nf_ct_seq_offset(ct, IP_CT_DIR_ORIGINAL, 950), 0);
+	KUNIT_EXPECT_EQ(test, nf_ct_seq_offset(ct, IP_CT_DIR_ORIGINAL, 1000), 0);
+	KUNIT_EXPECT_EQ(test, nf_ct_seq_offset(ct, IP_CT_DIR_ORIGINAL, 1001), 8);
+}
+
+static void seqadj_signed_accumulation(struct kunit *test)
+{
+	struct nf_conn *ct = test->priv;
+
+	nf_ct_seqadj_set(ct, IP_CT_ESTABLISHED, htonl(1000), 8);
+	nf_ct_seqadj_set(ct, IP_CT_ESTABLISHED, htonl(2000), -12);
+
+	KUNIT_EXPECT_EQ(test, nf_ct_seq_offset(ct, IP_CT_DIR_ORIGINAL, 1999), 8);
+	KUNIT_EXPECT_EQ(test, nf_ct_seq_offset(ct, IP_CT_DIR_ORIGINAL, 2000), 8);
+	KUNIT_EXPECT_EQ(test, nf_ct_seq_offset(ct, IP_CT_DIR_ORIGINAL, 2001), -4);
+}
+
+static void seqadj_wraparound(struct kunit *test)
+{
+	struct nf_conn *ct = test->priv;
+
+	nf_ct_seqadj_set(ct, IP_CT_ESTABLISHED, htonl(0xfffffff0), 4);
+	KUNIT_EXPECT_EQ(test, nf_ct_seq_offset(ct, IP_CT_DIR_ORIGINAL, 0), 4);
+
+	nf_ct_seqadj_set(ct, IP_CT_ESTABLISHED, htonl(0x10), 3);
+	KUNIT_EXPECT_EQ(test, nf_ct_seq_offset(ct, IP_CT_DIR_ORIGINAL, 0x10), 4);
+	KUNIT_EXPECT_EQ(test, nf_ct_seq_offset(ct, IP_CT_DIR_ORIGINAL, 0x11), 7);
+}
+
+static void seqadj_direction_isolation(struct kunit *test)
+{
+	struct nf_conn *ct = test->priv;
+
+	nf_ct_seqadj_init(ct, IP_CT_ESTABLISHED, 6);
+	nf_ct_seqadj_init(ct, IP_CT_ESTABLISHED_REPLY, -3);
+	nf_ct_seqadj_set(ct, IP_CT_ESTABLISHED_REPLY, htonl(500), 2);
+
+	KUNIT_EXPECT_EQ(test, nf_ct_seq_offset(ct, IP_CT_DIR_REPLY, 500), -3);
+	KUNIT_EXPECT_EQ(test, nf_ct_seq_offset(ct, IP_CT_DIR_REPLY, 501), -1);
+	KUNIT_EXPECT_EQ(test, nf_ct_seq_offset(ct, IP_CT_DIR_ORIGINAL, 500), 6);
+	KUNIT_EXPECT_EQ(test, nf_ct_seq_offset(ct, IP_CT_DIR_ORIGINAL, 501), 6);
+}
+
+static void seqadj_reset_reuse(struct kunit *test)
+{
+	struct nf_conn *ct = test->priv;
+
+	nf_ct_seqadj_init(ct, IP_CT_ESTABLISHED, 5);
+	nf_ct_seqadj_set(ct, IP_CT_ESTABLISHED, htonl(1000), 8);
+	nf_ct_seqadj_init(ct, IP_CT_ESTABLISHED_REPLY, -3);
+	KUNIT_ASSERT_EQ(test, nf_ct_seq_offset(ct, IP_CT_DIR_ORIGINAL, 1000), 5);
+	KUNIT_ASSERT_EQ(test, nf_ct_seq_offset(ct, IP_CT_DIR_ORIGINAL, 1001), 13);
+
+	/* A reopened connection can start with a zero offset. */
+	nf_ct_seqadj_reset(ct, IP_CT_ESTABLISHED);
+	nf_ct_seqadj_init(ct, IP_CT_ESTABLISHED, 0);
+	KUNIT_EXPECT_EQ(test, nf_ct_seq_offset(ct, IP_CT_DIR_ORIGINAL, 1000), 0);
+	KUNIT_EXPECT_EQ(test, nf_ct_seq_offset(ct, IP_CT_DIR_ORIGINAL, 1001), 0);
+	KUNIT_EXPECT_EQ(test, nf_ct_seq_offset(ct, IP_CT_DIR_REPLY, 1001), -3);
+
+	/* The old correction position must not block the first new change. */
+	nf_ct_seqadj_set(ct, IP_CT_ESTABLISHED, htonl(100), 2);
+	KUNIT_EXPECT_EQ(test, nf_ct_seq_offset(ct, IP_CT_DIR_ORIGINAL, 100), 0);
+	KUNIT_EXPECT_EQ(test, nf_ct_seq_offset(ct, IP_CT_DIR_ORIGINAL, 101), 2);
+}
+
+static struct kunit_case seqadj_cases[] = {
+	KUNIT_CASE(seqadj_correction_boundary),
+	KUNIT_CASE(seqadj_retransmission),
+	KUNIT_CASE(seqadj_out_of_order),
+	KUNIT_CASE(seqadj_signed_accumulation),
+	KUNIT_CASE(seqadj_wraparound),
+	KUNIT_CASE(seqadj_direction_isolation),
+	KUNIT_CASE(seqadj_reset_reuse),
+	{}
+};
+
+static struct kunit_suite seqadj_suite = {
+	.name = "nf_conntrack_seqadj",
+	.init = seqadj_test_init,
+	.test_cases = seqadj_cases,
+};
+
+kunit_test_suite(seqadj_suite);
+
+MODULE_DESCRIPTION("KUnit tests for conntrack TCP sequence adjustment");
+MODULE_LICENSE("GPL");

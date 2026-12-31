Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710234;
	b=fyJ7YwE55qGJkyGMasmQll3d7isAXr65Rt7oxtZKFtds1uOYKzlO3oaUiB1D0N9l/wwm
	 /z3qkv2+9m66r23ddMVf+JeTznm2AmrvlGvxz5OcCAcUBU4/nTjInLeGoZ0c86vg7zsMm
	 SZrpECRMb4khCEuJaZ9fAIK/WoG40FZ/ycdFCy8S1iE2o1JU2+a06HNR34BCXf0R+fwvA
	 3GRERnsUfppZmQ7sCuy8UUizuwkcNZsGfHMLDH4Npm91h3NzGe+Wxqrjtl2VQdmnOJhpM
	 PcaYXwiW+jH544KqpDRZ+3PLvx9H7q0qEFen6hppaeSvx7mjbe0cy74iep10kt9f7bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ljdl+JCyWeYcQfrEMSMaAEi5X8G4RyvRos6enfkWRFg=;
	b=3BvC7QwoVHWWWgkM9/fqKW4iwaoLBfE842I1ecZH3O7/94Uiaw3/7RXprjT24QkZQmUC
	 VGCbmzoJA3isIUGT4l8hPwkk/eg+BSUX2uDm03Eh5P4dqrvDge0eUJO6Bx9jyHsUyeSaH
	 H7f083v/HEo/fobkZu8q38Vx0w5ld+VFbwLZpKqtGZJNRgIoWC4FByYsROGCIUZePdQXU
	 EzbmzVB/k3g2Dll0icskDQlbZBjhS8+jF/2HFRKf8CXvZNstrUiIcOVXTPxckqh9Oq/f7
	 Nik9l7Mvij6tZfivlME0dUIrfCltcUeWk5nF7xB3VYFQ9LCkHMkNH53B4bc4AaGQKzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QF6Z1pqh;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3763606A696
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:43:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3763606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QF6Z1pqh
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso75794245e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:43:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798710232; x=1799315032; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ljdl+JCyWeYcQfrEMSMaAEi5X8G4RyvRos6enfkWRFg=;
        b=QF6Z1pqh5+Wxp58EKNYu5yiYIW6VaEf+F5frLOO8lXbL/vQbhPUchJTChNcKVGMMEJ
         1KUWL6x5+4PIPdV5TswTqGZYhLniFiAP1ZFTQWXolftHJjsg5SNiOCAR70z5wSlVqS6N
         SfEMUFyWjWSqtRLS/pODZM0g2pP4n9/Pad8p4rvMOdZCviGbv9MOBcvoFnHikVB+HpV5
         MnfbrVxSpY2cz/WIDwXNOUX7a1/j0BPqwWsD+fnQXjSWmOS/dcL5QoeYNzjvllqXpAMq
         m2mZ8I6BS7FNJyw50Zqxo4bmAt4j/KVbi3GzE8xOig0bhWduBZHrJ68u8x02fzx8LahS
         H2kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710232; x=1799315032;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ljdl+JCyWeYcQfrEMSMaAEi5X8G4RyvRos6enfkWRFg=;
        b=wT+a9VQG7Jjr19r8k8nmQj9a4xO4OeQC4B250rqs1YvKesUSgF78hgXdk7zwJ09pz8
         L6kt11c1tUWbdb8csWmcpfGMvGYF3BTUvmot1SqguNMdXW83X9ivqLV2//VUQXZ1gce2
         kbBYh/rJR5qA3d4S1xFqbIF98d+B9rectj45E2rMU6hn6bxoOFQk9Lcv1MH9aWrtVz5d
         x8P/FbF3OFE4I3l1+QOlC9onQlJchNHptH7bdNAsz/z4rtxmwq5cr0lgmXFwogscusv+
         L8wSgJkIYDl/6nDcXDfCMJQMENkGCN98zMGlheAwWvYNduu0FdgEshkhl75RRlDX94sI
         zr5g==
X-Forwarded-Encrypted: i=1; AL+hErERzF5BUYTFxd7OLrOsJPMl2P50ApyMVllfvtNTc3+wybygiK2qWMtVEHLaZun63QoMQn2xrIZpAkgp99M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxBThqHlJoGJ1kfkY0jio6NDEBbnd75PIG0o39Cjk2ItDUHGDH
	RwFad2EKXPfE9UnkqElniQNCEM5bkyxg5MQDTnSxq3Ghpar+NZxp0gGXEfnLq+ao
X-Gm-Gg: AZFdTZfdT5XdSXr1M03+2nfKiwFygD3At8WAtSjaT/+pOywm+147pXos9bq4sucLa7W
	m7jZnZloJBS+UjuOHpxAQl2Q1cSNp0Awq0WRc1MRRQKyR1cnBX4bn4MU9dt4MXrL8isoaWypDJZ
	OyiMuqlWGTaHuL+H3doO6Ee3girUldq8L/F78e9lJyMCRTxyBiezffpvbM9xskMeessrptE4y9N
	90EmOdiDS3d4+vW6wS/8Jm6VzQuO5svu2BOYQK0aCTfhO2sY68e7jplSGT2oiNfNjqWVjjVo5Lk
	Id1lKpflJ0qJQBpInLrLZnZ6KLcmcx1FNW54JVufSsmdgdFS2Xy5vEqoghxwD2ZwEii1OLLLtjT
	i1xx7Oue7sHH7dFhOMzzqSY4wUWIg4ELwyCH19AFDjibYXFh2i0/USPpf2RjweJVzfFp+N3zVQl
	yRgZBsmkjEacVnmwTgaRUG0jCXHFBcsjNRHYp5jwMCi6L1RLyEyYjprnanhB1m/ShNtC4Z/pyXo
	W+5meUkQyIWrlXHPt6feRrcPoNAy88MMsYTLn5MgR2bOLzcU5pUc3+RYjyNfvyA8a8suv3lDQBB
	NZjNw4V0DToqVVAWHuM9XYRmzjvep9fPFcBQJ0kydr31LdPIK3KV7njKv9TQC0eMLCr/2zeJ/Uc
	sdQW09p+BYK/mkUXFlXgfdQ==
X-Received: by 2002:a05:600c:3e85:b0:4bb:56bb:1196 with SMTP id 5b1f17b1804b1-4bdcf8cf2e5mr465411145e9.23.1798710232036;
        Thu, 31 Dec 2026 01:43:52 -0800 (PST)
Received: from ideapad-amd-linux ([80.117.238.158])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm55251394f8f.15.2026.12.31.01.43.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:43:51 -0800 (PST)
From: Jacopo Labardi <jacopolabardi@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: marcel@holtmann.org,
	luiz.dentz@gmail.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH bluetooth-next] Bluetooth: SCO: Allow a 12 ms first attempt for transparent eSCO
Date: Thu, 31 Dec 2026 10:43:40 +0100
Message-ID: <20261231094340.146050-1-jacopolabardi@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Some peers reject the usual transparent eSCO settings for a negotiated
speech codec. On AirPods Pro 3 with HFP codec ID 256, enhanced setup
at 13 and 8 ms returned completion status 0x20. A separate comparison
with Setup Synchronous Connection (0x0428) failed at 13 ms and
succeeded at 12 ms.

Let the audio gateway request a per-socket preference before connect().
It knows which codec was negotiated. The kernel selects the HCI command
and owns the retry state. Avoid inferring the codec from transparent
transport or matching specific devices in the kernel.

Use a u32 at SOL_SCO with SCO_SETUP_PREFERENCE. Zero selects the usual
policy. SCO_SETUP_T2_12MS requests one attempt with the T2 packet type
and retransmission effort but Max_Latency set to 12 ms. Read back the
requested policy, not the negotiated link parameters.

Limit this to outgoing transparent 16-bit eSCO over HCI. Skip the hint
if the command or either side's 2-Mbit support is unavailable. Leave
the ordinary attempt index untouched so a retryable completion can
still use the full standard table. A command status error can instead
reach userspace directly.

With an earlier prototype, command-to-completion times on one setup
were 354.0 and 625.7 ms with the preference, versus 3207.8 and 3047.7
ms when tried last. These are setup times, not acoustic latency.
The RFC itself was tested with a virtual HCI controller. All 79
control cases and 33 additional cases passed, including rejection,
exhaustion and unavailable capabilities.

This RFC builds on "Bluetooth: hci_conn: Stop retrying exhausted eSCO
settings" applied to bluetooth-next. Is a named preference at SOL_SCO
appropriate, or would an existing option be a better fit? Option 3
is provisional. No userspace ABI allocation is assumed.

Automated code generation assisted with adapting the prototype,
writing virtual controller tests and drafting this explanation.

Signed-off-by: Jacopo Labardi <jacopolabardi@gmail.com>
---
 include/net/bluetooth/hci_core.h |  3 ++-
 include/net/bluetooth/sco.h      |  5 ++++
 net/bluetooth/hci_conn.c         | 31 +++++++++++++++++++++----
 net/bluetooth/sco.c              | 39 +++++++++++++++++++++++++++++++-
 4 files changed, 71 insertions(+), 7 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index c3acafaae..9277ea25e 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -852,6 +852,7 @@ struct hci_conn {
 	struct hci_link *link;
 
 	struct bt_codec codec;
+	bool sco_t2_12ms;
 
 	void (*connect_cfm_cb)	(struct hci_conn *conn, u8 status);
 	void (*security_cfm_cb)	(struct hci_conn *conn, u8 status);
@@ -1687,7 +1688,7 @@ struct hci_conn *hci_connect_acl(struct hci_dev *hdev, bdaddr_t *dst,
 				 enum conn_reasons conn_reason, u16 timeout);
 struct hci_conn *hci_connect_sco(struct hci_dev *hdev, int type, bdaddr_t *dst,
 				 __u16 setting, struct bt_codec *codec,
-				 u16 timeout);
+				 bool t2_12ms, u16 timeout);
 struct hci_conn *hci_bind_cis(struct hci_dev *hdev, bdaddr_t *dst,
 			      __u8 dst_type, struct bt_iso_qos_ext *qos,
 			      u16 timeout);
diff --git a/include/net/bluetooth/sco.h b/include/net/bluetooth/sco.h
index 214409527..982a8312b 100644
--- a/include/net/bluetooth/sco.h
+++ b/include/net/bluetooth/sco.h
@@ -43,4 +43,9 @@ struct sco_conninfo {
 	__u8  dev_class[3];
 };
 
+/* Outgoing setup preference (__u32), set before connect(). */
+#define SCO_SETUP_PREFERENCE	0x03
+#define SCO_SETUP_DEFAULT	0
+#define SCO_SETUP_T2_12MS	1
+
 #endif /* __SCO_H */
diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index 47bffb3b7..eb86e12f9 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -417,7 +417,8 @@ static int hci_enhanced_setup_sync(struct hci_dev *hdev, void *data)
 	return -EINVAL;
 }
 
-static bool hci_setup_sync_conn(struct hci_conn *conn, __u16 handle)
+static bool hci_setup_sync_conn(struct hci_conn *conn, __u16 handle,
+				bool direct)
 {
 	struct hci_dev *hdev = conn->hdev;
 	struct hci_cp_setup_sync_conn cp;
@@ -428,7 +429,8 @@ static bool hci_setup_sync_conn(struct hci_conn *conn, __u16 handle)
 	conn->state = BT_CONNECT;
 	conn->out = true;
 
-	conn->attempt++;
+	if (!direct)
+		conn->attempt++;
 
 	cp.handle   = cpu_to_le16(handle);
 
@@ -438,6 +440,10 @@ static bool hci_setup_sync_conn(struct hci_conn *conn, __u16 handle)
 
 	switch (conn->setting & SCO_AIRMODE_MASK) {
 	case SCO_AIRMODE_TRANSP:
+		if (direct) {
+			param = &esco_param_msbc[0];
+			break;
+		}
 		if (!find_next_esco_param(conn, esco_param_msbc,
 					  ARRAY_SIZE(esco_param_msbc)))
 			return false;
@@ -461,7 +467,7 @@ static bool hci_setup_sync_conn(struct hci_conn *conn, __u16 handle)
 
 	cp.retrans_effort = param->retrans_effort;
 	cp.pkt_type = __cpu_to_le16(param->pkt_type);
-	cp.max_latency = __cpu_to_le16(param->max_latency);
+	cp.max_latency = cpu_to_le16(direct ? 12 : param->max_latency);
 
 	if (hci_send_cmd(hdev, HCI_OP_SETUP_SYNC_CONN, sizeof(cp), &cp) < 0)
 		return false;
@@ -483,6 +489,16 @@ bool hci_setup_sync(struct hci_conn *conn, __u16 handle)
 	int result;
 	struct conn_handle_t *conn_handle;
 
+	/* Consume the hint once without advancing the normal T2/T1 index. */
+	if (conn->sco_t2_12ms) {
+		conn->sco_t2_12ms = false;
+		if (conn->parent && (conn->hdev->commands[16] & 0x08) &&
+		    lmp_esco_2m_capable(conn->hdev) &&
+		    lmp_esco_2m_capable(conn->parent) &&
+		    hci_setup_sync_conn(conn, handle, true))
+			return true;
+	}
+
 	if (enhanced_sync_conn_capable(conn->hdev)) {
 		unsigned int count;
 
@@ -517,7 +533,7 @@ bool hci_setup_sync(struct hci_conn *conn, __u16 handle)
 		return result == 0;
 	}
 
-	return hci_setup_sync_conn(conn, handle);
+	return hci_setup_sync_conn(conn, handle, false);
 }
 
 struct le_conn_update_data {
@@ -1955,7 +1971,7 @@ static struct hci_link *hci_conn_link(struct hci_conn *parent,
 
 struct hci_conn *hci_connect_sco(struct hci_dev *hdev, int type, bdaddr_t *dst,
 				 __u16 setting, struct bt_codec *codec,
-				 u16 timeout)
+				 bool t2_12ms, u16 timeout)
 {
 	struct hci_conn *acl;
 	struct hci_conn *sco;
@@ -1967,6 +1983,10 @@ struct hci_conn *hci_connect_sco(struct hci_dev *hdev, int type, bdaddr_t *dst,
 		return acl;
 
 	sco = hci_conn_hash_lookup_ba(hdev, type, dst);
+	if (sco && (t2_12ms || sco->sco_t2_12ms)) {
+		hci_conn_drop(acl);
+		return ERR_PTR(-EBUSY);
+	}
 	if (!sco) {
 		sco = hci_conn_add_unset(hdev, type, dst, 0, HCI_ROLE_MASTER);
 		if (IS_ERR(sco)) {
@@ -1984,6 +2004,7 @@ struct hci_conn *hci_connect_sco(struct hci_dev *hdev, int type, bdaddr_t *dst,
 
 	sco->setting = setting;
 	sco->codec = *codec;
+	sco->sco_t2_12ms = t2_12ms;
 
 	if (acl->state == BT_CONNECTED &&
 	    (sco->state == BT_OPEN || sco->state == BT_CLOSED)) {
diff --git a/net/bluetooth/sco.c b/net/bluetooth/sco.c
index b553f3ab5..372cb69dd 100644
--- a/net/bluetooth/sco.c
+++ b/net/bluetooth/sco.c
@@ -66,6 +66,7 @@ struct sco_pinfo {
 	__u32		flags;
 	__u16		setting;
 	struct bt_codec codec;
+	bool t2_12ms;
 	struct sco_conn	*conn;
 	struct delayed_work	timeout_work;
 };
@@ -329,6 +330,7 @@ static int sco_connect(struct sock *sk)
 	bdaddr_t src, dst;
 	struct bt_codec codec;
 	__u16 setting;
+	bool t2_12ms;
 	int err, type;
 
 	lock_sock(sk);
@@ -336,6 +338,7 @@ static int sco_connect(struct sock *sk)
 	bacpy(&dst, &sco_pi(sk)->dst);
 	setting = sco_pi(sk)->setting;
 	codec = sco_pi(sk)->codec;
+	t2_12ms = sco_pi(sk)->t2_12ms;
 	release_sock(sk);
 
 	BT_DBG("%pMR -> %pMR", &src, &dst);
@@ -360,8 +363,14 @@ static int sco_connect(struct sock *sk)
 		break;
 	}
 
+	if (t2_12ms && (type != ESCO_LINK || codec.data_path ||
+			setting != BT_VOICE_TRANSPARENT_16BIT)) {
+		err = -EOPNOTSUPP;
+		goto unlock;
+	}
+
 	hcon = hci_connect_sco(hdev, type, &dst,
-			       setting, &codec,
+			       setting, &codec, t2_12ms,
 			       READ_ONCE(sk->sk_sndtimeo));
 	if (IS_ERR(hcon)) {
 		err = PTR_ERR(hcon);
@@ -1020,6 +1029,26 @@ static int sco_sock_setsockopt(struct socket *sock, int level, int optname,
 		assign_bit(BT_SK_DEFER_SETUP, &bt_sk(sk)->flags, opt);
 		break;
 
+	case SCO_SETUP_PREFERENCE:
+		if (level != SOL_SCO) {
+			err = -ENOPROTOOPT;
+			break;
+		}
+		if (optlen != sizeof(opt) ||
+		    (sk->sk_state != BT_OPEN && sk->sk_state != BT_BOUND)) {
+			err = -EINVAL;
+			break;
+		}
+		err = copy_safe_from_sockptr(&opt, sizeof(opt), optval, optlen);
+		if (err)
+			break;
+		if (opt > SCO_SETUP_T2_12MS) {
+			err = -EINVAL;
+			break;
+		}
+		sco_pi(sk)->t2_12ms = opt;
+		break;
+
 	case BT_VOICE:
 		if (sk->sk_state != BT_OPEN && sk->sk_state != BT_BOUND &&
 		    sk->sk_state != BT_CONNECT2) {
@@ -1128,6 +1157,7 @@ static int sco_sock_getsockopt_old(struct socket *sock, int optname,
 	struct sock *sk = sock->sk;
 	struct sco_options opts;
 	struct sco_conninfo cinfo;
+	u32 pref;
 	int err = 0;
 	size_t len;
 
@@ -1138,6 +1168,13 @@ static int sco_sock_getsockopt_old(struct socket *sock, int optname,
 	lock_sock(sk);
 
 	switch (optname) {
+	case SCO_SETUP_PREFERENCE:
+		pref = sco_pi(sk)->t2_12ms;
+		len = min(len, sizeof(pref));
+		if (copy_to_iter(&pref, len, &opt->iter_out) != len)
+			err = -EFAULT;
+		break;
+
 	case SCO_OPTIONS:
 		if (sk->sk_state != BT_CONNECTED &&
 		    !(sk->sk_state == BT_CONNECT2 &&

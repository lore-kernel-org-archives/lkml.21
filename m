Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244852;
	b=4ClKHpN2jCkuSAy7U0fIzWfiyd8JIWFH11CD5S4o0XVh9bubMuwhT0wJgwV1qlAMnPsN
	 9JrXDzbDbob36fYgBhFjUpJlD+EV91bTj/17FFZy/FVX4YVqy4pDMhqd3dyFzQNFKfTzF
	 drZznbRVaQPTDaeLs9hJZRfA0WMoy/PJzC7ypE43Bin0Qhk8BUxhd9TVyRc+GNABmLnla
	 Bve/kER0QA0Ia1HtemRneiCDunh7DX1ZqZKZqCchEJPAEesiXbyUQ3jox6HPCthL0vCaA
	 4v5DeLtTQwKdxWWSW5uo42EUDKFvkQ8op15+J7xMeRhT/UBrRBU4UWvt7autyRaGQXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uVl+g//LDpcvxSsoaWJ8MgpgpBW//bY93vzTVuDLwrE=;
	b=aZNXgQC8N98IVbF5tRi7WIYRbZ2CTx08qFuaI0qh2j1ZH3jEbosOJciLITsDk8wJBU18
	 LvHVQLl3EePvtg0FLh45d/BeGrXAevoNXjzojTrKawKuVsH1WUhL63VfnK37aQMOInSZi
	 uVgauMgGqHJqpJD1/leeogd/ysDLgy+kuAkD2oHsem6b9MHy/9mauBl9JA+RNrJl/vtlt
	 /uOHJe/e2DpsoJayQjem3q6t6dgJHAiPOcFZNNEQkLGzbq9vgq2tvYaudP3zAwVwgIWoK
	 9iQ3dxEjeVZI4LV3RcH3RpCO2jrc8W6uaMeEKG4Xec2K4sMdfyeRDcWNkGsRusLrHRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umhqCMy7;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B618D606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B618D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umhqCMy7
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c516a192844so436783066b.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:40:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797244850; x=1797849650; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uVl+g//LDpcvxSsoaWJ8MgpgpBW//bY93vzTVuDLwrE=;
        b=umhqCMy7nR0djSu7MZNi0PlN2oFyBa7qhGPQHiyAwSZ3SN7K+BJBgKQLlhjBP59KLC
         MMn8Yc3PR+8Vqho56//7gqhCHAcsyLuTOysK38/2+l3Ys22uTVaJRtpje8mzTGNbHpg6
         YeVou1iRBeOoD3izII87/4y0y3GCnw9ByPFyoHT8KTWyuk+/iR4KF5AiozJbTV0c1GSn
         /Ooq+tGkwm0iv7w6XF3S1lRI3qOc4ITyClP7FX53uPket2tZxoR/NfGcmdaeRiXT3rgu
         u3mmiJEYzdcTbxMMp2NO+zAY8gSEwBRkhpjGFgASeK4oGeuD4Wk+HUaFBUO7h9OulW3I
         X+yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244850; x=1797849650;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uVl+g//LDpcvxSsoaWJ8MgpgpBW//bY93vzTVuDLwrE=;
        b=Y+b/S827CX4LaHKDdapeWYbdwn7ZFWLF9auvYH+cSmeVdnshTJsQIcL6SiwbUkSMbV
         sh/qWUjfDHpUdbSnTnpWunG6cMldnfpSpcd3LcYgNC11jbXhmPYpbJgSDgwRj9G2L0hg
         g0XUZ2e4JU9tMZZaLeuEcBk5C3A22IOVcrHR+Kh92uowj9sof/LYxDD7iV37SLO6D+3F
         rhS8pPx7mnynjcyMgwIjMUEeULl+GelQ4EjgE2xCdE9nc9FormKo3Av2mRoD7Y1EX3+C
         pEodckSMQ9oLI8+7w73pu62RUORJzi7//HCR69oPFOj2H4TNssv5SySi0YPJD4nHIZFy
         HizA==
X-Forwarded-Encrypted: i=1; AL+hErG+M43nE5byi7PiElUZNPBiZz/tV/g2c32ycrp/9Mm+O/L/BJwayVd1olPK8pVDFSi6DtiNFuDYuwgMcQg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/t2QlGe45tJRDDIToBwHozlmtK0wucsGVXt/7zyKBu6HU8OBGG
	rVSMStfaOzaQOa23XBAk5Q3Yt6abHqhQ73F/qp3rq5TqsQfpMV/vVinr
X-Gm-Gg: AZFdTZcDRBF3P3PcPrzCcnf4tNZmn4ne5xOzLyUbaus7Jclie/95ab+Mej9h7OSpqIw
	Dk7ZibEv4Odr0CQfwioznxRDmDKtOmewxax14ye2winu+A4Bdf4ssJk5LN5D1sOPvSy8QE14QlI
	jemypl3B3CIs/+Mz/7Tdf/lz4wC17X2uoj0S0UEKdhlTP2qS40jCzhyNOnnnTqYtbuofXkrRZef
	BuNpcoc2RaxhgKAEiaAoEpCTB1jfHYLU74EICIFMsTaRWWJWCrIHQ1SH9xWntNHaoxw/DpGlddJ
	kAYvULFhpI1yce2oGyc/mjHNlgPGl32cl+QRGXt1AOOc2lYsDkg/G7rwHMHTE2tn1fINiw0KoE5
	FTV7T35ZkSuR8SmV4UTElGKUeqDtNHssnD6v1XV3fU4nHAPGgz7q6j2w3iwiorzR1LIJof12//B
	GLp0GI/lCnAVaGiMLUT2VW20+LFkv+qxapuWJFUngcIwjdW0q5S5lJhWJOZqeIdDIzpHww167mJ
	O4qxe+kpB18TF0Qr1owIHakj1qOLG+iCip3r69cHi3nA1DDKFkRINgFKkvRKulQRh1n++oV1duE
	JimyKZsitdCxCRWpbJwk9TS366ooRdn8S6JVlRX/hROhFC9A5Jp0L0zo4g2zk57kY3K12YtKr2v
	j7EPC5UbwrmfCMstMCg==
X-Received: by 2002:a17:907:859c:b0:c55:9069:319c with SMTP id a640c23a62f3a-c55edd7c5e2mr374842966b.31.1797244849791;
        Mon, 14 Dec 2026 02:40:49 -0800 (PST)
Received: from localhost.localdomain (173.242.112.181.16clouds.com. [173.242.112.181])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56016813c7sm159382866b.9.2026.12.14.02.40.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:40:49 -0800 (PST)
From: VeroFess <coderzeng@gmail.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] NFSD: Fix nfs module refcount leak in nfsd4_interssc_connect()
Date: Mon, 14 Dec 2026 18:40:16 +0800
Message-ID: <20261214104016.215453-1-coderzeng@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Haibo Zeng <coderzeng@gmail.com>

nfsd4_interssc_connect() calls get_fs_type("nfs") before allocating
dev_name, running nfsd4_ssc_setup_dul(), and checking for an existing
(*nsui)->nsui_vfsmount. Only the vfs_kern_mount() branch drops
type->owner with module_put(). If dev_name allocation fails, if
nfsd4_ssc_setup_dul() returns an error, or if (*nsui)->nsui_vfsmount
is already populated on a repeat inter-server COPY from the same source
server, the function returns without releasing the nfs module
reference.

Move get_fs_type("nfs") right before vfs_kern_mount(). Keep status
initialized to nfserr_nodev for the !dev_name error path, and call
nfsd4_ssc_cancel_dul() if get_fs_type("nfs") fails.

Found by static analysis (Invar Verifier).

Fixes: ce0887ac96d3 ("NFSD add nfs4 inter ssc to nfsd4_copy")
Cc: stable@vger.kernel.org
Signed-off-by: Haibo Zeng <coderzeng@gmail.com>
---
Verification summary:
  Entry:    nfsd4_interssc_connect() (fs/nfsd/nfs4proc.c:1864)
  Property: get_fs_type("nfs") (:1914) paired with module_put(type->owner) (:1932)
  Path:     !dev_name (:1920), setup_dul err (:1925), or cached nsui_vfsmount (:1927) -> exit

Tested on 7.4.0-rc6 in QEMU with inter_copy_offload_enable=Y across
four back-to-back inter-server COPY calls: /sys/module/nfs/refcnt went
5 -> 6 -> 7 -> 8 -> 9 before this patch and 5 -> 6 -> 6 -> 6 -> 6 with
it applied.

 fs/nfsd/nfs4proc.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c
index 627a7201d..eb4fafdee 100644
--- a/fs/nfsd/nfs4proc.c
+++ b/fs/nfsd/nfs4proc.c
@@ -1911,9 +1911,6 @@ nfsd4_interssc_connect(struct nl4_server *nss, struct svc_rqst *rqstp,
 	snprintf(raw_data, raw_len, NFSD42_INTERSSC_MOUNTOPS, ipaddr);
 
 	status = nfserr_nodev;
-	type = get_fs_type("nfs");
-	if (!type)
-		goto out_free_rawdata;
 
 	/* Set the server:<export> for the vfs_kern_mount call */
 	dev_name = kzalloc(len + 5, GFP_KERNEL);
@@ -1927,6 +1924,13 @@ nfsd4_interssc_connect(struct nl4_server *nss, struct svc_rqst *rqstp,
 	if ((*nsui)->nsui_vfsmount)
 		goto out_done;
 
+	type = get_fs_type("nfs");
+	if (!type) {
+		status = nfserr_nodev;
+		nfsd4_ssc_cancel_dul(nn, *nsui);
+		goto out_free_devname;
+	}
+
 	/* Use an 'internal' mount: SB_KERNMOUNT -> MNT_INTERNAL */
 	ss_mnt = vfs_kern_mount(type, SB_KERNMOUNT, dev_name, raw_data);
 	module_put(type->owner);

base-commit: 2d775f3bede520b963e0321c89f8d2a63465d42d
-- 
2.43.0


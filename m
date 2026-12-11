Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993301;
	b=piFaJ2Lw2sPJ4yFyOF9KYKY6YzptRHsu8G+MVn0AxBUUFt3too5JK36ncgg/iWDCAIfQ
	 1Zc7m+q/gx+7MYxxz9kC5aqZfvgPQymDCTFwOYvlHMVmEy9P9NNFcPPfXyPyP93lb5gqM
	 KjI0AU8VJhp3AJkJNhhzcxCIZq+hl+hsgCKbjK/OF8M9cuc7ytzTp9QCDMYgknLozzfd9
	 Log2PIDk8TtG4vi0a78O92eBesGbjxCQu6PY1SIR9ZAWNCSXjKnxx+hPleqDxi/X0FLVo
	 IUIFumvyFvCkhoI/+TeFQZgILk4tB1kVqumJ83eLFGmmF7NMUeuQNGUq5vVLbt0yF1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VdQGng5O+phJrjH7vwj2Mv+5/qvDoegINKM5s4fxpHA=;
	b=sb1QYbszISqCPHGebD+oBfZ5G76YOG/YDbbs30JegWEh/Q6h2hzXnwbPRUbA2iyJeNpE
	 Z64/0ceOp11M1VK888AOMI+zkvgbj80I7CzzSTitJ35crPAzUMzaHbSHEikH8C5Zn6t9j
	 +kfM/skXwMe80cY5X96IEK4/EcNvsUg+liRH1njs7kYl+LNvTmoQAe8TcMPc0wo1nINZx
	 pU0vX3OjxOXLbdTDB0uX6F8xNBNty/MhjjB+vLUYbwnnmQhlbC7qoUT8qu2/DVokNQx7U
	 yUgZGMhx2En2siQ29+aKGsTdNgZetD7VWenX10I5otGlTk/DtCZ4SxfAbSRqUSTKBbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eL7zIxk6;
	arc=none smtp.remote-ip=74.125.227.198
Received: from mail-pi2-f6.google.com (mail-pi2-f6.google.com [74.125.227.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DB52606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DB52606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eL7zIxk6
Received: by mail-pi2-f6.google.com with SMTP id 41be03b00d2f7-ce139d9dff7so508778a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:48:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993301; x=1797598101; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VdQGng5O+phJrjH7vwj2Mv+5/qvDoegINKM5s4fxpHA=;
        b=eL7zIxk6+EyxMdvPVT6y91paCpjkBUZr5CaLVxgyeLxhqQ5MpPncRqyU6SxY4LUErf
         mWBX9YhcvIpeslNHOeS9ip0TBew0bD4DIQZ6lEn4prxOwHJ4Ixhs49p0J/PIyKTOSiFS
         dGyeCFUacXl7tDetpEIXsBrCLAvIMksnn2vDVeNPNr05g3XStIs4vFlCnH3mcK5bexrV
         /ptq6+47e0zL0t4eAUIYyYbqWoDXMyaqEBMNrv3uWIdeErz0DU3E7NXsruIe9Jeub6KJ
         ykVZiJOHETiuk+/TOad3yMVrqsbjRzlPV9b452gFWWUV9JK8sbOICt2DXv0CLwFaJV5M
         Jriw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993301; x=1797598101;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VdQGng5O+phJrjH7vwj2Mv+5/qvDoegINKM5s4fxpHA=;
        b=b/4cRDUePW3z4n18LBg9vpPIGOEQPi5EI1UbqBlB5HaLcPqIsHvPcB2fjDWe+1bJoA
         QC1ha3uLopnQbJeyX/M+2GI6PlCSf2uOm/GIo4cnq9SLgxTAjgc1+wBBK01yZKbnAvTU
         PWTkXW95Dr13s2Znw5OvDGQMUIRqyfT2+cfm3jgGO4wxaFxsdP7c2RVQroGrfWNQxCJP
         mk4+KEKnhBfu5zo2qI3mrR430RF1J4QEQz6yirOVPYS27U0lMXcqlgEl9heNsThGuTUX
         2xToAM0QIQnkQLksGJmf2v0U71rc3nVXnkZiwxHiZkCfgKAMS8VIeAI/u7WaRGTT0bh2
         jWmg==
X-Forwarded-Encrypted: i=1; AL+hErE/aKKFpilVw2z1hNEtjbWEY/ohAGOPlcHlW2mr+EKykpCtBgeplZ9tNyW/Cy264XWVALqZXKtwY9oqZFU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3ZGLSNnecdxMS5+DEXgswRlBIoHyY1jEhRTnPnTuhksLKpCN9
	bgMkIYS65WgRCNw8Fb+XJGftqQypmbYO6M/SUjV5EzATR4VO4dpslhKz
X-Gm-Gg: AZFdTZd3a/WatHpmhZRmhgpM4FHkSmtrAkUjR7g7X6FaUAMkEU0wj59C6PA4jaBqiWV
	4UFR/roR7ivmyW4h7uwi6sYwAUawY+VaLLKTNcuaT3X5bnl8n/Zbcnv0/O/1KYMVoJ4etH2Ejfv
	kgPtIHhyaDJR7vILnqo1CPEGFY/Uh661IQZr2nsJqcVPa3HvZ82Yhd6QmqcyYaek2LBkmPCj0cu
	MnRrBKgpYggMYzL9pr6bSJe3P4xo1LUgfw6tW7VLD5EH3Mxi1Cal2LoGKNvAgEALbeIDU14Ja2Z
	30WWhylq6GROgUrkRHSJ1Q+V+rbb65w9hiNFECcydimY86c/I4xfcNw1rG8lJc2mGuBtWvglCGg
	hOUiI3v/RkvubzgrvHPhd8zgKS6y7UZycIsOUw3wRe5ASLRwxWNQ/x5EOC58yi88wkuao+gs6Fc
	980uKyUZPjoWTYSMCUqEhu4Z0Vatw2UsnU19W4313ZRQ68+SozKJ2eOb2qlWU9vBWYyMyU9NLc7
	t3PRE9NNCSWJ6vuuSDVRsi2+UJJgztnxkvyK0rNzayZm8yjRuvryC+U5DarQtXPCwuynytGUihx
	SiN0He/gFSJVIlVz+VQ2FeBLD1PkiI//pUVjUraNKA==
X-Received: by 2002:a05:6a00:2e07:b0:8e3:beab:f56d with SMTP id d2e1a72fcca58-8e7c5d2f2ddmr2629851b3a.41.1796993300673;
        Fri, 11 Dec 2026 04:48:20 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e8be0859casm551981b3a.27.2026.12.11.04.48.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:48:20 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-f2fs-devel@lists.sourceforge.net
Cc: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	linux-kernel@vger.kernel.org,
	Yifei Chu <yifeichu24@gmail.com>
Subject: [PATCH v2 1/2] f2fs: return an error when the entry to unlink is not found
Date: Fri, 11 Dec 2026 12:48:12 +0000
Message-Id: <20261211124813.719943-2-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211124813.719943-1-yifeichu24@gmail.com>
References: <20261211124813.719943-1-yifeichu24@gmail.com>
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

f2fs_find_entry() can return NULL with a folio that is not an error
pointer, and in that case @err is still the result of the previous
f2fs_dquot_initialize() calls, so f2fs_unlink() returns 0 without having
removed anything.

That 0 is indistinguishable from a successful removal for the caller.
Through ->unlink() it is hard to reach, because the VFS looks the entry up
first, but f2fs_symlink() calls the function directly and the rollback
added by the next patch has to tell "the removal was performed" from
"there was nothing to remove": return -ENOENT when the entry is not found.

This says nothing about whether an entry may be left behind; that is what
the rollback path in f2fs_symlink() deals with.

Signed-off-by: Yifei Chu <yifeichu24@gmail.com>
---
 fs/f2fs/namei.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/f2fs/namei.c b/fs/f2fs/namei.c
index cac03b8..4f93e1e 100644
--- a/fs/f2fs/namei.c
+++ b/fs/f2fs/namei.c
@@ -582,8 +582,12 @@ static int f2fs_unlink(struct inode *dir, struct dentry *dentry)
 
 	de = f2fs_find_entry(dir, &dentry->d_name, &folio);
 	if (!de) {
-		if (IS_ERR(folio))
-			err = PTR_ERR(folio);
+		/*
+		 * f2fs_symlink() uses this function to roll back a name it has
+		 * just created, so a missing entry means the removal did not
+		 * happen and must not be reported as success.
+		 */
+		err = IS_ERR(folio) ? PTR_ERR(folio) : -ENOENT;
 		goto out;
 	}
 

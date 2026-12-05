Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796434305;
	b=nqH8K1/yF07Lw6hLHnAYpKV2YVjckvKQyL3FtHKyWlma35ereZQGH/MTzeK07+waneXP
	 cSsEtz9W8WS1SCcop/yHsgI5X/4NLCSK4C3GkkX0yjxk/Pr9flScj27o6fFcVec7v5Qk/
	 R+td6Y0eOg1Xa3ld9iO3LXhD4RjtMr2p/gr8WMsxipBoH8zbTw15rS6iaNu03QHU9xecO
	 9iTvQzxkfbT4ZagnINym2CXkUCFNfIdgU0IzU8hSQf+ytGErTntLw8TUAt22p5Qaxkrxw
	 BrGkXwc/X6eVjoXBFAwjzeobzqQCt+MCVQEe3/ez7s3nZzpRiUBQT3sbNg+6sVe+/tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=du0K4kYzjtqroTkOrO9BewjhDxCLIvCss9e85JIa1XA=;
	b=YhF9F7pKvP9bRwkEGabttVzsicm2BJoDGYUiTDrNpFmg9oOACYAgUUTZG35OWLQQXNsI
	 TeJikFJo0Ed0gV5N/ZLPFzr36pi3Ji4ifZHI/2cDQuXyYK3wa3DtIyrOG15Ohc1tO2zXQ
	 WeuN32nJ7qqvg/7kxkT2eW+0ywlIKNoBST+O5wxQEWSXhZEFCRq5KbZUomngVTWPIWs/c
	 yNmOdXzIw6ideo7qauxnvqIPKws1GapkNm/H6J17AgNkAUVgW0e8RcqPHNTSM/Ev1f8kL
	 IlQVzugJ+WrpKKSEUl3daEFx2KL45tuQt0/itkB5HwvXGY3WKVcp+KKeaK+AM2P8A1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GVCAIq8A;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD9D8606A335
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 01:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD9D8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GVCAIq8A
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b502b9b702so14748017b3.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 17:31:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796434304; x=1797039104; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=du0K4kYzjtqroTkOrO9BewjhDxCLIvCss9e85JIa1XA=;
        b=GVCAIq8ALbQWVAyZyemwX/03l877+9staAg9q9+hMnWMzIx/AuemVkyWo1N7wgfmyX
         5urVueUImd4wNfcu4AFyco+UJX1/OivdhJnC1JvdGwxBQoX2j1IClVNayRuKFOJFZO5K
         M5ct9b5zgJvO7asow7ODUuWtsKKETOPXT3I955h1bEQZexW5iYd08Bhou8wMSIV+pK/S
         fKYqhnLOlXR2obs3Kkh6VkRZ/Bx3II0t9jwKs6x37WfVwpcSCVTq2//+kPWFqNvEiLr5
         4AXAwLBVZVs22ssI2ubZNXplZaqmaxq6sxY5LbqqleyQT4IqraWyNDEON6KCr9qmf+vb
         aOJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796434304; x=1797039104;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=du0K4kYzjtqroTkOrO9BewjhDxCLIvCss9e85JIa1XA=;
        b=LvBJKtJMKeacXSNr+3dfTbCTRFpQOAOtzxkUiLT7DAQAqw8a/68CfquLIg7/5woQca
         msH39pJA0BflbtZbxeTEW7feDAWHF5xe4fpycz3/UgmKk2fOm6ZFEbDPdCwkBFo+qWUf
         dCqhJGGpKxE3a6dZ3g38NDPBvasPzyOneV9XMov99BZXfbF1b+QcdPTYAk/nATQlYOUI
         MBFraGOpSjt14f0Vsj8o29AoqHBbAJvSInjPFAMZD5xo+DWgL8jm/p7zb3x/y8tCae6A
         OPomVJ/lmHC1omwV8xN7jO9vR8yTOyZT5ZM7Ei9KNw79OwlvK2WRV6KXjSTveKrNRGfQ
         ibrw==
X-Forwarded-Encrypted: i=1; AL+hErEyzhivpdlhCjHr2oWFlFzoSqeGwmOM0pYlhGZpMjgz52cBhjXWX/xBbV6ApObr1ehCoQaCOEahblRM6lQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJ8PymMFFi+X/k2fg8W9qg+sSa1PMNdiUQO1JOoACidq76qwDe
	qXYyrULXEFJM+oRjvJXlEHbrk71tIQvouzc+NyBdsoK+b9EkZ5Ukq4TmbuHqoyWZrCA=
X-Gm-Gg: AZFdTZcx4NXk4gZAysHqoLs6JNe9e7a7kD6obcB2ye9v01o0qkOMOFTXf3xXzbLCoyD
	nrjQ0cD0EG8RsbBWHjz7A39hUXcbTzO7REwk/fTF48pnrNxIUsvyB0U3raiQsaJKl72PTNI2RFo
	CNv0iGTS2FsGmZzSw3v6eIciV1PNkRaifv5DHVxuEUREpASMHokB8Q3ud0exB6rtuHk+DjcEBPi
	V0sd50wIuk4xU79XOuTiEkzA6PGYAUFOZF59C203SzYfi745vbQWjZQcauy+2qRsrKGlb5h5gmd
	2z69FEISYFed2PxtEXghIT1v4jtszRxfmonzUe3gLFbPM4lr2mN0I/iE51G1Kosg95oafpG2hKx
	ZResNsrBmaEmmHL7O+F+Dl2CdnOOf/l5oXwJ+N0x3kLGQljQ+EXKtE6wRYnb++bBn/MgrTLlZ1v
	7g1RLx313+xFrOKylmMDcq+Cy8/WF/FIWxr2vmruPhr02jy8727aD9eHgyqAFkPQ8nrHc2uCKWF
	qqmwpulZgVY9CIkXd3p4CAMGNQOKErQphbVIdJd/krPMXnRZ8tqlE5v5exoa//SXkrNloWSg4Pg
	fTh554ApS/Rg4G3QtZgvxzQHuq89xIOHIJd3UrdcJ/Genx60CiHgRDUfpQS2p6T1j2/Q3gP//6x
	/GKg9bKmye92IdEEB/YN3VIELjOk9lbHbj/lSEPz0oWT9bHeZCtOoH0K/HjSGIMkCJJXoGBVA
X-Received: by 2002:a05:690c:6806:b0:8b2:ff8c:63b5 with SMTP id 00721157ae682-8b660d78611mr15773097b3.46.1796434303728;
        Fri, 04 Dec 2026 17:31:43 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:d9f4:eaa9:479c:5d66])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660e183acsm17228137b3.45.2026.12.04.17.31.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 17:31:42 -0800 (PST)
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vdubeyko@coreweave.com,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	stable@vger.kernel.org
Subject: [PATCH 6/6] hfs: stop at the first matching entry of the old partition map
Date: Fri,  4 Dec 2026 17:31:27 -0800
Message-ID: <20261205013127.1533652-7-slava@dubeyko.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205013127.1533652-1-slava@dubeyko.com>
References: <20261205013127.1533652-1-slava@dubeyko.com>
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

When hfs_part_find() finds a matching "TFS1" entry in the old partition
map, it adds the start of the partition to *part_start and sets
*part_size, but it doesn't leave the loop. It goes on checking the rest
of the 42 entries, so without the part= mount option every following
"TFS1" entry adds its start to *part_start again. As a result, the MDB is
looked for at the sum of the partition starts, which is not the start of
any partition, and the size of the last entry is used with it. Also,
hfs_part_valid() checks the following entries against the already
shifted *part_start.

The new partition map branch of hfs_part_find() and the hfsplus code
stop at the first matching entry. Do the same for the old partition map.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: stable@vger.kernel.org
cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
cc: Yangtao Li <frank.li@vivo.com>
cc: linux-fsdevel@vger.kernel.org
---
 fs/hfs/part_tbl.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/hfs/part_tbl.c b/fs/hfs/part_tbl.c
index 05c4c360bd68..5764e282b779 100644
--- a/fs/hfs/part_tbl.c
+++ b/fs/hfs/part_tbl.c
@@ -117,6 +117,7 @@ int hfs_part_find(struct super_block *sb,
 				*part_start += entry_start;
 				*part_size = entry_count;
 				res = 0;
+				break;
 			}
 		}
 		break;
-- 
2.53.0


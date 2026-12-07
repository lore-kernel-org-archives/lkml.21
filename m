Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613692;
	b=a7Al69wcBQ+vVtEKUDJMPMLgnWqTwamOA/z49HV6I7EqUo6YNldYcjJ5/q8AhC9uFg+x
	 8Ud2+JHNBDMe1ZF1F266WMpJCNwdvcEapGwBLAZTOBLxO4xl1H1myO2T4dw+EACJc9Jip
	 NEdtPL0ebUxquAbHf76d/XODs3mA9d69SIWsB57LO5R9qNzoKReGdug3GRJkbLloGpPS1
	 G+1AMwwOd9Sv6UgluH0QKn1Atbm2y7e5TXYRApI5+uQhL806kizcHDivbTj8t6SE8p4v7
	 0u9bJlHCxrA1WmdJVviE0G7azp7aoPUcpZ7ylxXdNtgQXLvTuqjihwy8UOATyG4/XaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7SJ03pl8awNfwu8yEWQpAs8rw1oQmcE7fn8dkxDS4EI=;
	b=OpW7YGdOTU8M0vtv3hjZEyuzXsIy48GaiVibyRNYYgqFRYZf8uRCQPb5U6qk8mSPSNwa
	 ntADA781v5SbXkyEBdsZGvVLc66HikWQKbza3pfby+QYqdki09QXa1HETgxFH3X8LL0YM
	 bpn/Cj+/Ru1mc+V9LReFT56mwA7bg+gOFXD7V1xcYE816mG+vLYiTul0GIlTskw+KzXAd
	 qb5Kn8ZZDN3c36TK8l0Pbm6DTqPoscHSDdNbBb7F91no2fk1vRxXyGYZBvQBsjW0J4KzN
	 m+21aJdDqknK1kZH8AK3X4J3QGWr+XDme52qONwXusL8E80lD1nFukSFQVWM7fC+mHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=fjaJgrps;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A4E5606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A4E5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=fjaJgrps
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386ab9ab619so4657250eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 19:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796613690; x=1797218490; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7SJ03pl8awNfwu8yEWQpAs8rw1oQmcE7fn8dkxDS4EI=;
        b=fjaJgrpsosxZQRdL8OFxbiYou28UL136FcOIPpFUETMGALBiHuoQg4St4NgzUaaaqK
         KKQpHbgdSPF8ngHc5MKtOaRM8RuIgxhb54GwrsCYum1vHJVG9ceNoSWOlHuwIdxmQTih
         dTvTV2M0SRzXe20PGXxSlBNmQiOGwqOpnJkq8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613690; x=1797218490;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7SJ03pl8awNfwu8yEWQpAs8rw1oQmcE7fn8dkxDS4EI=;
        b=Y1LgYyyJ+UYx6T8vRR8S6kueqLi7HnsvQEklAqE7plmg2x1PvmSNCYjKTQZ4Idf6ba
         v7N3QalEm0sWhTJhoGYyaxMQ2+gB2Rxx5sS2huKsw/oXd+l2I8lfpRBlcTF7ZOlT2Fck
         iZzRnVIRs6ZQdCdO4ci59XdOBvjp06egS9k9byEE7fmSzGitgQKGRnB5rYkob+9Mwibz
         w63yi3xnPHH5G+llirVKhaKcLmpnA6xphItvLd5Q3XYK9/wMc55iNMu4Cxrz9Panpk/9
         /K+AG0ydD++z0TRrGTYw3/M3Q4LaLRhwZ47E5GaduhHw15ilm3HkPV8PPUnrfj/3T8o1
         GefA==
X-Forwarded-Encrypted: i=1; AL+hErEwG0rMihqwGwaZAGw3rN8iwVOpZLtCrec6PdfMH5fcg4EpGiwB8k4DEUUNgx6lDIGwIyD9KQBRxzjxMuI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEw1rDctB2ZMKMKZJR4dQ/jpp6SlRQHTZl6twlCfC6SQWCOhjUA
	aM8J6Bt7Xqz5RCwtnySTjaCYOGBkOeoTQT0MdGK9OLJPNtn40m5WSS+vM8yBt8lt5AD58VbKXKI
	+p7HR47M=
X-Gm-Gg: AZFdTZfiiffWaz/633fy5sRBV0C+Ool9qMqHvIOuhbv3vi31/RBOGNgd/+19QFB5kg1
	dZOQB8Ys/rIeqIbWE0Qoa9EASj8iVzWoVq74ME6kUpGAUrBvfqv1tbCSKsJQ68nkH5BBBknDL4M
	swWm8GINR4AGZE5soD4vJzxg6cgRG60Ad3KvXVrHbvneA6fRANOn3pmaWJBnijBFltfukXvKOfP
	ichr0dtWQvxMTLlpHWyX/A67M/iIQKlqK8MtsNSjqowb0FzGXMGbPrSPS/T2b3MMU8wb7Ir56EK
	0ChARJdPqLEqdpeN2nMdBbxanW+fohvsMy1fJMJEyg/Lgbsmcph8LYPLQudyWipTdsx5kcn1lTC
	0DnbAbyYzCOs+b42GlM+ethj8WfiBf6Sn3M6c572LDEsby35wzzePjBqxKjc2Ne1ioUp8hnPk1A
	GkQd+PmutbWe5LbMSF/8NZ6WVa7yhrzy97U7o9ur8FqK0wDfZTxzUfJx4/N6ycF+kkoqFPCNNTh
	NiMKVGSKNYLjBA5qsbDHgIRJliaUrbMGJSGWhYs3+Cvf1gfbuiYfkumxJLCiImMbJYzrOnPyhxo
	oZKkE6JvB6A4gC8GXCCn/KrFFvVBPwCtVCSeN8QqHs1SQi3j+43XEWxUvgKg7AvhvdQVXGoASMk
	XUdXrjcjvG0/gXZx6KAhA6xxvoKZPaJNJo6Wjyl0YOHHo8DahOJgrHX/tcx+xtk9K
X-Received: by 2002:a05:693c:8801:20b0:389:9468:48c9 with SMTP id 5a478bee46e88-38994684a16mr2793010eec.0.1796613690124;
        Sun, 06 Dec 2026 19:21:30 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm40742383eec.19.2026.12.06.19.21.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:21:29 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Dave Chinner <dgc@kernel.org>
Cc: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org,
	"Darrick J . Wong" <djwong@kernel.org>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: Re: [BUG] xfs: log recovery copies a logged fork root by its own record count, into a fork sized by an unchecked di_forkoff
Date: Mon,  7 Dec 2026 08:51:24 +0530
Message-Id: <xfs-log-retest-dgc-v2.20261207@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <axXFWpY0WytxFbkh@dread>
References: <xfs-log-fork-root.20261206@iiitd.ac.in> <axXFWpY0WytxFbkh@dread>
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

Dave Chinner wrote:
> Please retest against this series:
>
> https://lore.kernel.org/linux-xfs/20261116231707.3625263-1-dgc@kernel.org/
>
> and tell me which of the issues you have reported are not correctly
> handled.

None.  With V2 on top of d70570cf8003, every reproducer from our seven
log recovery reports now fails the mount with -EFSCORRUPTED and no
KASAN report: the fork root one, buffer regions, inode regions,
ilf_boffset, dquot qlf_boffset, the inode buffer verifier and the short
first region.  So do four more of the same kind we had not sent (short
inode, buffer, quotaoff and icreate format regions); we won't send
them.  Logs as the kernel wrote them still recover.

Our patches for the seven can be dropped.

> Secondly: Don't make developers have to read a 300 line essay for a
> simple bug report.

Understood.  From now on it will be one short patch per bug, with
everything in the commit message.

Thanks,
Piyus
